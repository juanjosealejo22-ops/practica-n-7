defmodule ProblemB do
  def main do
    input = IO.read(:all) |> String.split() |> Enum.map(&String.to_integer/1)
    if input != [] do
      [n, m, x | rest] = input
      books = parse_books(rest, m, [])

      min_cost = solve(0, n, m, x, books, 0, Tuple.duplicate(0, m))

      if min_cost == :infinity do
        IO.puts("-1")
      else
        IO.puts(min_cost)
      end
    end
  end

  def parse_books([], _m, acc), do: Enum.reverse(acc)
  def parse_books(list, m, acc) do
    {book_data, rest} = Enum.split(list, m + 1)
    [cost | skills] = book_data
    parse_books(rest, m, [{cost, List.to_tuple(skills)} | acc])
  end

  # Recursión evaluando tomar o no tomar cada libro
  def solve(idx, n, _m, _x, _books, current_cost, current_skills) when idx == n do
    if skills_satisfied?(current_skills, _x, _m) do
      current_cost
    else
      :infinity
    end
  end

  def solve(idx, n, m, x, books, current_cost, current_skills) do
    {cost, skills} = Enum.at(books, idx)

    # Opción 1: No comprar el libro actual
    cost_without = solve(idx + 1, n, m, x, books, current_cost, current_skills)

    # Opción 2: Comprar el libro actual
    next_skills = add_skills(current_skills, skills, m)
    cost_with = solve(idx + 1, n, m, x, books, current_cost + cost, next_skills)

    min(cost_without, cost_with)
  end

  def skills_satisfied?(skills, x, m) do
    Enum.all?(0..(m-1), fn i -> elem(skills, i) >= x end)
  end

  def add_skills(s1, s2, m) do
    List.to_tuple(for i <- 0..(m-1), do: elem(s1, i) + elem(s2, i))
  end
end

ProblemB.main()
