
case Application.get_env(:docex, :store, [])[:adapter] do
  Docex.Store.Ecto ->
    defmodule Docex.Dev.Repo do
      @moduledoc false

      use Ecto.Repo,
        otp_app: :docex,
        adapter: Ecto.Adapters.Postgres
    end

  _ ->
    :ok
end
