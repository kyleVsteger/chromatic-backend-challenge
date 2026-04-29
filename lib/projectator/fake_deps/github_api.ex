defmodule Projectator.FakeDeps.GithubApi do
  @moduledoc """
  Simulates the GitHub API. Treat this like an external dependency - not code we control.
  """

  def get_repository(owner, repo, opts \\ %{}) do
    Process.sleep(1000)  # simulate network latency

    token = Map.get(opts, :token)

    if is_nil(token) do
      {:error, %{errors: [%{type: "NOT_FOUND", message: "Could not resolve to a Repository."}]}}
    else
      {:ok, %{
        data: %{
          repository: %{
            "id" => "#{owner}/#{repo}",
            "name" => repo,
            "owner" => %{"login" => owner},
            "nameWithOwner" => "#{owner}/#{repo}",
            "url" => "https://github.com/#{owner}/#{repo}"
          }
        }
      }}
    end
  end
end
