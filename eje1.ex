defmodule ProblemA do
  def main do
    input = IO.read(:all) |> String.split()
    if input != [] do
      {n, rest} = Integer.parse(hd(input))
      coords = parse_coords(rest, [])

      total_dist = sum_all_distances(coords)
      # La fórmula simplificada para el promedio de los N! caminos es:
      # (Suma de todas las distancias entre pares) * 2 / N
      ans = (total_dist * 2.0) / n
      :io.format("~.10f~n", [ans])
    end
  end

  def parse_coords([], acc), do: Enum.reverse(acc)
  def parse_coords([x, y | rest], acc) do
    parse_coords(rest, [{String.to_integer(x), String.to_integer(y)} | acc])
  end

  def sum_all_distances(coords) do
    for c1 <- coords, c2 <- coords, c1 < c2, reduce: 0.0 do
      acc -> acc + dist(c1, c2)
    end
  end

  def dist({x1, y1}, {x2, y2}) do
    :math.sqrt(:math.pow(x1 - x2, 2) + :math.pow(y1 - y2, 2))
  end
end

ProblemA.main()
