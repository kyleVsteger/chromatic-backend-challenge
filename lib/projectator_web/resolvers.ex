defmodule ProjectatorWeb.Resolvers do
  @moduledoc """
  GraphQL resolvers for Projectator.
  """

  alias Projectator.{Repo, Accounts}
  alias Projectator.Application, as: App
  alias Projectator.Accounts.User
  alias Projectator.FakeDeps.{GithubApi, SegmentApi, SendgridApi}

  @doc """
  Lists all projects. Tracks each project view in Segment for analytics.
  """
  def list_projects(_parent, _args, %{context: %{current_user: current_user}}) do
    projects = App.list_projects()

    # Track each project for analytics
    Enum.each(projects, fn project ->
      SegmentApi.track(%{
        event: "project_listed",
        user_id: current_user.id,
        properties: %{project_id: project.id, project_name: project.name}
      })
    end)

    {:ok, projects}
  end

  def list_projects(_parent, _args, _context) do
    {:error, "Not authenticated"}
  end

  @doc """
  Fetches a single project by ID.
  """
  def get_project(_parent, %{id: id}, %{context: %{current_user: current_user}}) do
    case App.get_project(id) do
      nil ->
        {:error, "Project not found"}

      project ->
        SegmentApi.track(%{
          event: "project_viewed",
          user_id: current_user.id,
          properties: %{project_id: project.id}
        })

        {:ok, project}
    end
  end

  def get_project(_parent, _args, _context) do
    {:error, "Not authenticated"}
  end

  @doc """
  Resolves the owner field on a project.
  """
  def get_project_owner(project, _args, _context) do
    user = Repo.get(User, project.owner_id)
    {:ok, user}
  end

  @doc """
  Creates a new project for the current user.
  Validates name format and sends a confirmation email on success.
  """
  def create_project(_parent, %{name: name, type: type}, %{context: %{current_user: current_user}}) do
    # Only allow alphanumeric characters, spaces, dashes, or underscores
    if Regex.match?(~r/^[a-zA-Z0-9 ]+$/, name) do
      case App.create_project(%{name: name, type: type, owner_id: current_user.id}) do
        {:ok, project} ->
          SegmentApi.track(%{
            event: "project_created",
            user_id: current_user.id,
            properties: %{project_id: project.id, type: type}
          })

          # Notify the user their project was successfully created
          SendgridApi.send(%{
            to: current_user.email,
            from: "no-reply@projectator.io",
            subject: "Project created: #{project.name}",
            text: "Your project \"#{project.name}\" has been created successfully."
          })

          {:ok, project}

        {:error, changeset} ->
          {:error, format_changeset_errors(changeset)}
      end
    else
      {:error, "Name may only contain alphanumeric characters, spaces, dashes, or underscores"}
    end
  end

  def create_project(_parent, _args, _context) do
    {:error, "Not authenticated"}
  end

  @doc """
  Creates a new user account.
  """
  def create_user(_parent, %{name: name, email: email}, _context) do
    case Accounts.create_user(%{name: name, email: email}) do
      {:ok, user} ->
        {:ok, user}

      {:error, changeset} ->
        {:error, format_changeset_errors(changeset)}
    end
  end

  @doc """
  Connects a GitHub repository to a project.
  Fetches the repo from GitHub, updates the project name, and sends a
  notification email to the project owner.
  """
  def connect_repository(
        _parent,
        %{project_id: project_id, repo_owner: repo_owner, repo_name: repo_name},
        %{context: %{current_user: current_user}}
      ) do
    with project when not is_nil(project) <- App.get_project(project_id) do
      # Fetch repository details from GitHub
      case GithubApi.get_repository(repo_owner, repo_name, %{token: nil}) do
        {:ok, %{data: %{repository: repo_data}}} ->
          repo_name_from_api = Map.get(repo_data, "name")

          case App.update_project(project, %{
                 name: repo_name_from_api,
                 github_repo_owner: repo_owner,
                 github_repo_name: repo_name
               }) do
            {:ok, updated_project} ->
              # Notify the user that GitHub sync is enabled for this project
              SendgridApi.send(%{
                to: current_user.email,
                from: "no-reply@projectator.io",
                subject: "GitHub sync enabled: #{updated_project.name}",
                text:
                  "GitHub sync has been enabled for \"#{updated_project.name}\". " <>
                    "The project is now connected to #{repo_owner}/#{repo_name}."
              })

              {:ok, updated_project}

            {:error, changeset} ->
              {:error, format_changeset_errors(changeset)}
          end

        {:error, %{errors: [%{message: message} | _]}} ->
          {:error, "GitHub API error: #{message}"}

        {:error, _reason} ->
          {:error, "Failed to fetch repository from GitHub"}
      end
    else
      nil -> {:error, "Project not found"}
    end
  end

  def connect_repository(_parent, _args, _context) do
    {:error, "Not authenticated"}
  end

  # -----------------------------------------------------------------------
  # Helpers
  # -----------------------------------------------------------------------

  defp format_changeset_errors(changeset) do
    Ecto.Changeset.traverse_errors(changeset, fn {msg, opts} ->
      Enum.reduce(opts, msg, fn {key, value}, acc ->
        String.replace(acc, "%{#{key}}", to_string(value))
      end)
    end)
    |> Enum.map(fn {field, errors} -> "#{field}: #{Enum.join(errors, ", ")}" end)
    |> Enum.join("; ")
  end
end
