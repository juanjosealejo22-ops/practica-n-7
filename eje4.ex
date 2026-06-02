defmodule ProblemD do
  def main do
    case IO.read(:line) do
      :eof -> :ok
      line ->
        k = String.trim(line) |> String.to_integer()
        # Usamos la cola eficiente nativa de Erlang (:queue)
        q = :queue.from_list([1, 2, 3, 4, 5, 6, 7, 8, 9])
        solve(q, 1, k)
    end
  end

  def solve(q, count, k) do
    {{:value, curr}, q_rest} = :queue.out(q)

    if count == k do
      IO.puts(curr)
    else
      last_digit = rem(curr, 10)

      # Generar candidatos adyacentes válidos
      next_digits =
        [(last_digit - 1), last_digit, (last_digit + 1)]
        |> Enum.filter(fn d -> d >= 0 and d <= 9 end)

      new_q = Enum.reduce(next_digits, q_rest, fn d, acc_q ->
        :queue.in(curr * 10 + d, acc_q)
      end)

      solve(new_q, count + 1, k)
    end
  end
end

ProblemD.main()
