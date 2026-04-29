defmodule Projectator.FakeDeps.SegmentApi do
  @moduledoc """
  Simulates the Segment analytics API. Treat this like an external dependency - not code we control.
  """

  def track(opts) do
    Process.sleep(1000)  # simulate network latency
    IO.inspect(opts, label: "tracked to segment")
    :ok
  end
end
