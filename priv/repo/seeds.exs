alias Projectator.{Repo, Accounts.User, Projects.Project}
import Ecto.Query

# Create a seed user
user =
  case Repo.get_by(User, email: "jane.doe@example.com") do
    nil ->
      {:ok, u} =
        %User{}
        |> User.changeset(%{name: "Jane Doe", email: "jane.doe@example.com"})
        |> Repo.insert()

      u

    existing ->
      existing
  end

# Create seed projects if they don't already exist
[
  %{name: "frontend", type: "storybook", owner_id: user.id},
  %{name: "e2e-tests", type: "e2e", owner_id: user.id}
]
|> Enum.each(fn attrs ->
  unless Repo.exists?(from p in Project, where: p.name == ^attrs.name) do
    %Project{}
    |> Project.changeset(attrs)
    |> Repo.insert!()
  end
end)

IO.puts("Seeds complete.")
