defmodule AocElixir.Solutions.Y26.Day09 do
  alias AoC.Input
  alias AocElixir.BoardFixer

  def parse(input, _part) do
    Input.read!(input)
    |> BoardFixer.to_board()
  end

  def part_one(problem) do
    problem
    # |> BoardFixer.display()
    |> BoardFixer.fix()
    |> BoardFixer.compute_print_cost()
  end

  # def part_two(problem) do
  #   problem
  # end
end
