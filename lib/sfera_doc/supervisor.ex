defmodule Docex.Supervisor do
  @moduledoc false
  use Supervisor

  def start_link(opts) do
    Supervisor.start_link(__MODULE__, opts, name: __MODULE__)
  end

  @impl Supervisor
  def init(_opts) do
    children =
      [
        Docex.Cache.ParsedTemplate.worker_spec(),
        store_worker_spec(),
        Docex.Pdf.HotCache.worker_spec(),
        Docex.Pdf.ObjectStore.worker_spec(),
        chromic_pdf_spec()
      ]
      |> Enum.reject(&is_nil/1)

    Supervisor.init(children, strategy: :one_for_one)
  end

  defp store_worker_spec do
    case Application.get_env(:docex, :store, [])[:adapter] do
      nil ->
        nil

      adapter ->
        try do
          adapter.worker_spec()
        rescue
          UndefinedFunctionError ->
            raise """
            Docex: the configured store adapter module is not available.
            Make sure the adapter module exists and its dependencies are included:

                config :docex, :store, adapter: Docex.Store.ETS   # or Ecto / Redis
            """
        end
    end
  end

  defp chromic_pdf_spec do
    cond do
      Docex.Config.pdf_engine_adapter() != Docex.PdfEngine.ChromicPDF ->
        nil

      Keyword.get(Docex.Config.chromic_pdf_opts(), :disabled, false) ->
        nil

      true ->
        opts = Docex.Config.chromic_pdf_opts()
        {ChromicPDF, Keyword.delete(opts, :disabled)}
    end
  end
end
