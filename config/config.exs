import Config

# Example configuration — override in your app's config.exs:
#
# config :docex, :store,
#   adapter: Docex.Store.Ecto,
#   repo: MyApp.Repo
#
# config :docex, :cache,
#   enabled: true,
#   ttl: 300
#
# PDF hot cache (Redis or ETS):
# config :docex, :pdf_hot_cache,
#   adapter: :redis,
#   ttl: 60
#
# PDF object store (S3 / Azure / FileSystem):
# config :docex, :pdf_object_store,
#   adapter: Docex.Pdf.ObjectStore.S3,
#   bucket: "my-pdfs"
#
# config :docex, :chromic_pdf,
#   session_pool: [size: 2, timeout: 10_000]
#
# Template engine (defaults to Solid):
# config :docex, :template_engine,
#   adapter: Docex.TemplateEngine.Solid
#
# PDF engine (defaults to ChromicPDF):
# config :docex, :pdf_engine,
#   adapter: Docex.PdfEngine.ChromicPDF

persistence = System.get_env("STORAGE_ADAPTER")

cond do
  persistence == "ecto" ->
    import_config("store/ecto.exs")

  true ->
    :ok
end
