defmodule AocElixir.Solutions.Y26.Day02 do
  alias AoC.Input

  @transitions %{
    r: %{o: 1, y: 2, g: 3, b: 4, v: 5, r: 6},
    o: %{y: 1, g: 2, b: 3, v: 4, r: 5, o: 6},
    y: %{g: 1, b: 2, v: 3, r: 4, o: 5, y: 6},
    g: %{b: 1, v: 2, r: 3, o: 4, y: 5, g: 6},
    b: %{v: 1, r: 2, o: 3, y: 4, g: 5, b: 6},
    v: %{r: 1, o: 2, y: 3, g: 4, b: 5, v: 6}
  }
  @track ["r", "o", "y", "g", "b", "v"]

  def parse(input, _part) do
    Input.read!(input) |> String.trim() |> String.graphemes()
  end

  def part_one(problem) do
    problem
    |> Enum.reduce({:r, 0}, fn v, {curr, acc} ->
      v_atom = String.to_atom(v)
      new_acc = acc + get_in(@transitions, [curr, v_atom])
      {v_atom, new_acc}
    end)
    |> elem(1)
  end

  # def part_one_v2(problem) do
  #   for v <- problem do
  #
  #   end
  # end

  def part_two(problem) do
    counts =
      problem
      |> Enum.reduce(Map.new(), fn v, acc ->
        v_atom = String.to_atom(v)

        Map.update(acc, v_atom, 1, fn v -> v + 1 end)
      end)

    keys =
      [:r, :v, :b, :g, :y, :o] |> Enum.filter(fn v -> v in Map.keys(counts) end)

    trans_pairs = keys |> Enum.chunk_every(2, 1, :discard)

    own = keys |> Enum.map(fn k -> max(Map.get(counts, k) - 1, 0) * 6 end) |> Enum.sum()

    trans = trans_pairs |> Enum.map(fn path -> get_in(@transitions, path) end) |> Enum.sum()

    own + trans + 6
  end
end
