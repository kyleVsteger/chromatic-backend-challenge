defmodule ProjectatorWeb.Context do
  @behaviour Plug
  import Plug.Conn

  alias Projectator.{Repo, Accounts.User}
  import Ecto.Query

  def init(opts), do: opts

  def call(conn, _opts) do
    context = build_context(conn)
    Absinthe.Plug.put_options(conn, context: context)
  end

  defp build_context(_conn) do
    # TODO: implement real auth - currently picks first user from DB for convenience
    user = Repo.one(from u in User, order_by: [asc: :inserted_at], limit: 1)
    %{current_user: user}
  end
end
