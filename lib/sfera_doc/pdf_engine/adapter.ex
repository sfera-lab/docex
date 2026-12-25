defmodule Docex.PdfEngine.Adapter do
  @moduledoc """
  Behaviour for PDF engines used by Docex.
  """

  @type reason :: any()

  @callback render(binary(), keyword()) :: {:ok, binary()} | {:error, reason()}
end
