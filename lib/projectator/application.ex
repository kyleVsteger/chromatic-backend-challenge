defmodule Projectator.Application do
  @moduledoc false

  use Application

  import Ecto.Query, warn: false
  alias Projectator.Repo
  alias Projectator.Projects.Project

  @impl true
  def start(_type, _args) do
    children = [
      Projectator.Repo,
      ProjectatorWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: Projectator.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @doc """
  Returns the list of projects.
  """
  def list_projects do
    Repo.all(Project)
  end

  @doc """
  Gets a single project.
  Returns nil if the project does not exist.
  """
  def get_project(id), do: Repo.get(Project, id)

  @doc """
  Creates a project.
  """
  def create_project(attrs \\ %{}) do
    %Project{}
    |> Project.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a project.
  """
  def update_project(%Project{} = project, attrs) do
    project
    |> Project.changeset(attrs)
    |> Repo.update()
  end
end
