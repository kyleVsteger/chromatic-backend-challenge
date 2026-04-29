defmodule Projectator.Projects.Project do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "projects" do
    field :name, :string
    field :type, :string
    field :github_repo_owner, :string
    field :github_repo_name, :string
    belongs_to :owner, Projectator.Accounts.User, type: :binary_id
    timestamps()
  end

  def changeset(project, attrs) do
    project
    |> cast(attrs, [:name, :type, :owner_id, :github_repo_owner, :github_repo_name])
    |> validate_required([:name, :type, :owner_id])
  end
end
