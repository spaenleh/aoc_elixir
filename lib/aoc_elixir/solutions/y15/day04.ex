defmodule AocElixir.Solutions.Y15.Day04 do
  alias AoC.Input

  def parse(input, _part) do
    Input.read!(input)
    |> String.trim()
  end

  def part_one(key) do
    search_key(key, 1, 5) |> IO.inspect()
  end

  def part_two(key) do
    search_key(key, 1, 6)
  end

  def search_key(key, number, zeros) do
    case is_advent_coin(key, number, zeros) do
      true -> number
      false -> search_key(key, number + 1, zeros)
    end
  end

  defp is_advent_coin(key, number, zeros) when is_binary(key) and is_integer(number) do
    hash =
      :crypto.hash(:md5, "#{key}#{number}")
      |> Base.encode16()
      |> String.graphemes()

    Enum.slice(hash, 0, zeros) |> Enum.all?(fn a -> a == "0" end)
  end
end
