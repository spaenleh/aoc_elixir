defmodule AocElixir.Solutions.Y26.Day04 do
  alias AoC.Input

  def parse(input, _part) do
    Input.stream_file_lines(input, trim: true) |> Stream.map(&String.graphemes/1)
  end

  def part_one(problem) do
    problem
    |> Enum.map(fn sec ->
      1..Enum.count(sec)
      |> Enum.reduce_while(1, fn count, _ ->
        lines_up =
          Enum.chunk_every(sec, count, count, Stream.cycle(["?"]))
          |> IO.inspect(label: "chunks")
          |> Enum.zip()
          |> IO.inspect()
          |> Enum.all?(fn tpl ->
            tpl |> IO.inspect(label: "tuple")

            unique =
              tpl
              |> Tuple.to_list()
              |> Enum.filter(fn v -> v != "?" end)
              |> MapSet.new()
              |> Enum.count()

            case unique do
              0 -> true
              1 -> true
              _ -> false
            end
          end)
          |> IO.inspect(label: "all")

        case lines_up do
          true -> {:halt, count}
          false -> {:cont, count}
        end
      end)
    end)
    |> Enum.sum()
  end

  # def part_two(problem) do
  #   problem
  # end
end
