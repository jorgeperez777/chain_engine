defmodule ChainEngine do
  @moduledoc """
  Documentation for `ChainEngine`.
  """
  def init_chain() do
    quantity = IO.gets("Ingresa una cantidad ") |> String.trim()

    length = IO.gets("Ingresa una logitud de Cadena ") |> String.trim()

    with {:ok, quantity} <- validate_inputs(quantity, "Cantidad"),
         {:ok, length} <- validate_inputs(length, "Longitud") do
      core_chain(quantity, length)
    else
      {:error, error} -> {:error, error}
    end
  end

  defp validate_inputs(val, typeInput) do
    case Integer.parse(val) do
      {numero, ""} ->
        {:ok, numero}

      _ ->
        {:error, "#{typeInput} invalido"}
    end
  end

  defp core_chain(0, _length), do: IO.inspect("Cadena vacia")

  defp core_chain(quantity, _length) when quantity <= 0, do: IO.inspect("Cadena vacia")

  defp core_chain(quantity, length) do
    list_chain =
      Enum.to_list(1..quantity)
      |> Enum.reduce(MapSet.new(), fn _i, acc ->
        uuid_unique = generator_uuid_unique(length, acc)
        IO.inspect(uuid_unique)
        MapSet.put(acc, uuid_unique)
      end)

    {:ok, list_chain}
  end

  defp generator_uuid_unique(length, acc) do
    uuid = gereator_legth(length)

    if MapSet.member?(acc, uuid) do
      generator_uuid_unique(length, acc)
    else
      uuid
    end
  end

  defp gereator_legth(length) do
    (length * 2)
    |> :crypto.strong_rand_bytes()
    |> Base.url_encode64(padding: false)
    |> String.replace(~r/[-_ñÑ]/, "")
    |> String.slice(0, length)
  end
end
