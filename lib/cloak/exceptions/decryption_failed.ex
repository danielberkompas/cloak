defmodule Cloak.DecryptionFailed do
  @moduledoc """
  Indicates that a cipher was found for a given ciphertext, but could not
  decrypt it. The ciphertext was altered, or encrypted with a different key.
  """

  defexception [:message, :vault, :label]

  def exception(opts) do
    __MODULE__
    |> struct(opts)
    |> Map.put(
      :message,
      "The #{inspect(opts[:label])} cipher could not decrypt the ciphertext. " <>
        "It was altered, or encrypted with a different key."
    )
  end
end
