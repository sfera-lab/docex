defmodule Mix.Tasks.Docex.Ecto.Setup do
  @shortdoc "Generates a migration for the sfera_doc_templates table"

  @moduledoc """
  Generates a migration file for the `sfera_doc_templates` table.

  This task creates a migration in your app's `priv/repo/migrations` directory
  that you can then run with `mix ecto.migrate`.

  ## Usage

      mix docex.ecto.setup

  ## Example Output

      Creating priv/repo/migrations/20240101120000_create_docex_templates.exs
  """

  use Mix.Task

  @impl Mix.Task
  def run(_args) do
    Mix.Task.run("app.config")

    repo =
      try do
        Docex.Config.ecto_repo()
      rescue
        _ ->
          Mix.raise(
            "Docex: no Ecto repo configured. Add to your config:\n\n" <>
              "    config :docex, :store,\n" <>
              "      adapter: Docex.Store.Ecto,\n" <>
              "      repo: MyApp.Repo\n"
          )
      end

    timestamp = Calendar.strftime(DateTime.utc_now(), "%Y%m%d%H%M%S")
    repo_path = repo |> Module.split() |> List.last() |> Macro.underscore()
    migrations_path = Path.join(["priv", repo_path, "migrations"])
    filename = "#{timestamp}_create_docex_templates.exs"
    filepath = Path.join(migrations_path, filename)

    repo_name = repo |> Module.split() |> Enum.join(".")

    content = """
    defmodule #{repo_name}.Migrations.CreateDocexTemplates do
      use Docex.Store.Ecto.Migration
    end
    """

    File.mkdir_p!(migrations_path)
    File.write!(filepath, content)
    Mix.shell().info("Creating #{filepath}")
    Mix.shell().info("Run `mix ecto.migrate` to apply the migration.")
  end
end
