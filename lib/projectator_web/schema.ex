defmodule ProjectatorWeb.Schema do
  use Absinthe.Schema

  alias ProjectatorWeb.Resolvers

  object :user do
    field :id, non_null(:id)
    field :name, non_null(:string)
    field :email, non_null(:string)
    field :inserted_at, :string
  end

  object :project do
    field :id, non_null(:id)
    field :name, non_null(:string)
    field :type, non_null(:string)
    field :github_repo_owner, :string
    field :github_repo_name, :string
    field :inserted_at, :string

    field :owner, :user do
      resolve &Resolvers.get_project_owner/3
    end
  end

  query do
    field :projects, list_of(:project) do
      resolve &Resolvers.list_projects/3
    end

    field :project, :project do
      arg :id, non_null(:id)
      resolve &Resolvers.get_project/3
    end
  end

  mutation do
    field :create_project, :project do
      arg :name, non_null(:string)
      arg :type, non_null(:string)

      resolve &Resolvers.create_project/3
    end

    field :create_user, :user do
      arg :name, non_null(:string)
      arg :email, non_null(:string)

      resolve &Resolvers.create_user/3
    end

    field :connect_repository, :project do
      arg :project_id, non_null(:id)
      arg :repo_owner, non_null(:string)
      arg :repo_name, non_null(:string)

      resolve &Resolvers.connect_repository/3
    end
  end
end
