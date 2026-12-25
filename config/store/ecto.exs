import Config

config :docex,
  ecto_repos: [Docex.Dev.Repo]

config :docex, Docex.Dev.Repo,
  database: "sfera_doc_dev",
  hostname: "localhost",
  port: 5432,
  username: "postgres",
  password: "postgres",
  pool_size: 10

config :docex, :store,
  adapter: Docex.Store.Ecto,
  repo: Docex.Dev.Repo
