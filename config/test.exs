import Config

config :docex, :store, adapter: Docex.Store.ETS
config :docex, :cache, enabled: false
config :docex, :chromic_pdf, disabled: true

# Ecto test repo (SQLite, used by mix test.ecto)
config :docex, ecto_repos: [Docex.TestRepo]

config :docex, Docex.TestRepo,
  database: Path.expand("../priv/test_repo/test.db", __DIR__),
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: 5
