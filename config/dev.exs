import Config

config :projectator, Projectator.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "chromatic_projectator_dev",
  pool_size: 10

config :projectator, ProjectatorWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4000],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "dev_secret_key_base_at_least_64_chars_long_for_development_only_not_prod",
  watchers: []

config :logger, :console, format: "[$level] $message\n"

config :phoenix, :stacktrace_depth, 20
config :phoenix, :plug_init_mode, :runtime
