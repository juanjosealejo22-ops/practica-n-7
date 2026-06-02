defmodule ProblemC do
  @mod 1_000_000_007
  # Mapeo de caracteres a sus respectivas posiciones en "chokudai"
  @target %{?c => 1, ?h => 2, ?o => 3, ?k => 4, ?u => 5, ?d => 6, ?a => 7, ?i => 8}

  def main do
    case IO.read(:line) do
      :eof -> :ok
      line ->
        s = String.trim(line) |> String.to_charlist()

        initial_dp = Tuple.duplicate(0, 9) |> put_elem(0, 1)

        final_dp = Enum.reduce(s, initial_dp, fn char, acc_dp ->
          case Map.fetch(@target, char) do
            {:ok, idx} ->
              prev_val = elem(acc_dp, idx - 1)
              curr_val = elem(acc_dp, idx)
              put_elem(acc_dp, idx, rem(curr_val + prev_val, @mod))
            :error ->
              acc_dp
          end
        end)

        IO.puts(elem(final_dp, 8))
    end
  end
end

ProblemC.main()
