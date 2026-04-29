defmodule Projectator.Repo do
  use Ecto.Repo,
    otp_app: :projectator,
    adapter: Ecto.Adapters.Postgres
end
