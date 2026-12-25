defmodule Docex.Application do
  @moduledoc false
  use Application

  @impl Application
  def start(_type, _args) do
    Docex.Supervisor.start_link([])
  end
end
