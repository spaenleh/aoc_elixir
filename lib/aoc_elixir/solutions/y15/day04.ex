defmodule AocElixir.Solutions.Y15.Day04 do
  alias AoC.Input

  def parse(input, _part) do
    Input.read!(input)
    |> String.trim()
  end

  def part_one(key) do
    search_key(key, 5)
  end

  def part_two(key) do
    search_key(key, 6)
  end

  def search_key(key, zeros) do
    Stream.iterate(1, &(&1 + 1)) |> Enum.find(&advent_coin?(key, &1, zeros))
  end

  defp advent_coin?(key, number, zeros)
       when is_binary(key) and is_integer(number) do
    match?(<<0::size(4 * ^zeros), _::bitstring>>, :crypto.hash(:md5, "#{key}#{number}"))
  end
end
