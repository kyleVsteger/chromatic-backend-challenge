defmodule ProjectatorWeb.Router do
  use Phoenix.Router

  pipeline :api do
    plug :accepts, ["json"]
    plug ProjectatorWeb.Context
  end

  pipeline :graphiql do
    plug :accepts, ["html", "json"]
    plug ProjectatorWeb.Context
  end

  scope "/" do
    pipe_through :api

    get "/health", ProjectatorWeb.HealthController, :index

    forward "/graphql", Absinthe.Plug,
      schema: ProjectatorWeb.Schema,
      json_codec: Jason
  end

  if Mix.env() == :dev do
    scope "/" do
      pipe_through :graphiql

      forward "/graphiql", Absinthe.Plug.GraphiQL,
        schema: ProjectatorWeb.Schema,
        json_codec: Jason,
        interface: :playground
    end
  end
end
