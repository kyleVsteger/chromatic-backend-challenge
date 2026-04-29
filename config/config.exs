import Config

config :projectator, ecto_repos: [Projectator.Repo]

config :projectator, ProjectatorWeb.Endpoint,
  url: [host: "localhost"],
  render_errors: [formats: [json: ProjectatorWeb.ErrorJSON], layout: false]

import_config "#{config_env()}.exs"
