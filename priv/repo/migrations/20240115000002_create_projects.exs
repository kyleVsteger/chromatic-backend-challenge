defmodule Projectator.Repo.Migrations.CreateProjects do
  use Ecto.Migration

  def change do
    create table(:projects, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :name, :string, null: false
      add :type, :string, null: false
      add :owner_id, references(:users, type: :binary_id, on_delete: :delete_all), null: false
      add :github_repo_owner, :string
      add :github_repo_name, :string
      timestamps()
    end

  end
end
