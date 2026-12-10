defmodule AocElixir.Solutions.Y26.Day05 do
  alias AoC.Input
  alias AocElixir.Microwave

  def parse(input, _part) do
    Input.read!(input)
    |> String.trim()
    |> String.split(" ")
    |> Enum.map(&Microwave.parse/1)
  end

  def(part_one(ops)) do
    one_op =
      ops
      |> Enum.reduce(MapSet.new(), fn op, acc ->
        acc |> MapSet.put(Microwave.compute([op]))
      end)

    two_ops =
      for(a <- ops, b <- ops, do: [a, b])
      |> Enum.reduce(MapSet.new(), fn op, acc -> acc |> MapSet.put(Microwave.compute(op)) end)

    three_ops =
      for(a <- ops, b <- ops, c <- ops, do: [a, b, c])
      |> Enum.reduce(MapSet.new(), fn op, acc -> acc |> MapSet.put(Microwave.compute(op)) end)

    MapSet.union(one_op, two_ops) |> MapSet.union(three_ops) |> Enum.sum()
  end

  # def part_two(problem) do
  #   # 1...10000 |> 
  #   0
  # end
end
