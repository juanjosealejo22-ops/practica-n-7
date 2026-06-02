defmodule ProblemE do
  def main do
    input = IO.read(:all) |> String.split()
    if input != [] do
      [_n, _q, s | queries] = input
      chars = String.to_charlist(s) |> List.to_tuple()
      size = tuple_size(chars)

      # Precomputamos el mapa de prefijos
      pref = build_prefix(chars, size)

      # Procesamos todas las consultas
      process_queries(queries, pref)
    end
  end

  def build_prefix(chars, size) do
    Enum.reduce(1..(size - 1), %{1 => 0}, fn i, acc ->
      is_ac = (elem(chars, i - 1) == ?A and elem(chars, i) == ?C)
      added_value = if is_ac, do: 1, else: 0
      Map.put(acc, i + 1, Map.fetch!(acc, i) + added_value)
    end)
  end

  def process_queries([], _pref), do: :ok
  def process_queries([l_str, r_str | rest], pref) do
    l = String.to_integer(l_str)
    r = String.to_integer(r_str)

    ans = Map.get(pref, r, 0) - Map.get(pref, l, 0)
    IO.puts(ans)

    process_queries(rest, pref)
  end
end

ProblemE.main()
