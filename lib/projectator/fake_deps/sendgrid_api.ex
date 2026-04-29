defmodule Projectator.FakeDeps.SendgridApi do
  @moduledoc """
  Simulates the SendGrid email API. Treat this like an external dependency - not code we control.
  """

  def send(msg) do
    unless Map.get(msg, :text) || Map.get(msg, :html) do
      raise "Gimme something to send!"
    end

    Process.sleep(1000)  # simulate network latency
    IO.inspect(msg, label: "sent email via sendgrid")
    :ok
  end
end
