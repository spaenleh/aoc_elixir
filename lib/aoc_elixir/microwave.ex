defmodule AocElixir.Microwave do
  def parse(op_str) when is_binary(op_str) do
    clean_op = op_str |> String.replace("[", "") |> String.replace("]", "")

    case clean_op do
      "bksp" ->
        :bksp

      "oct" ->
        :oct

      "/" <> a ->
        {:divide, String.to_integer(a)}

      "*" <> a ->
        {:multiply, String.to_integer(a)}

      _ ->
        cond do
          String.contains?(clean_op, "->") ->
            [a, b] = String.split(clean_op, "->", parts: 2)
            {:replace, String.to_integer(a), String.to_integer(b)}

          true ->
            {:push, String.to_integer(clean_op)}
        end
    end
  end

  def compute(ops) do
    ops
    |> Enum.reduce(0, fn op, acc ->
      apply_op(op, acc)
    end)
  end

  defp apply_op({:push, a}, 0), do: a

  defp apply_op({:push, a}, acc),
    do: (Integer.digits(acc) ++ [a]) |> Integer.undigits()

  defp apply_op(:bksp, acc) do
    Integer.digits(acc) |> Enum.reverse() |> tl() |> Enum.reverse() |> Integer.undigits()
  end

  defp apply_op({:replace, a, b}, acc) do
    acc
    |> Integer.digits()
    |> Enum.map(fn v ->
      case v do
        ^a -> b
        _ -> v
      end
    end)
    |> Integer.undigits()
  end

  defp apply_op(:oct, acc) do
    acc
    |> Integer.to_string(8)
    |> String.to_integer()
  end

  defp apply_op({:divide, a}, acc), do: div(acc, a)
  defp apply_op({:multiply, a}, acc), do: acc * a
end
