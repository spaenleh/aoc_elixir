defmodule AocElixir.PasswordWord do
  def in_slice(pos, seed_len) do
    floor((:math.sqrt(1 + 8 * (pos - seed_len)) + 1) / 2)
  end

  def group_offset(pos, group, seed_len) do
    pos - seed_len - trunc(group * (group - 1) / 2)
  end

  def letter_at(pos, seed) do
    seed_len = String.length(seed)

    if pos < String.length(seed) do
      String.at(seed, pos)
    else
      # group number
      n =
        in_slice(pos, seed_len) |> IO.inspect(label: "n")

      # offset in group
      k = group_offset(pos, n, seed_len) |> IO.inspect(label: "k")
      next_index = (2 * n - 2 - k) |> IO.inspect(label: "j")
      IO.inspect(label: "----")
      letter_at(next_index, seed)
    end
  end
end
