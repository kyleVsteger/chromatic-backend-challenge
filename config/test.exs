import Config

config :projectator, Projectator.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "chromatic_projectator_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: 10

config :projectator, ProjectatorWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "test_secret_key_base_at_least_64_chars_long_for_testing_only_not_prod",
  server: false

config :logger, level: :warning
config :phoenix, :plug_init_mode, :runtime
