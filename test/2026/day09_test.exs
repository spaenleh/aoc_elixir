defmodule AocElixir.Solutions.Y26.Day09Test do
  alias AoC.Input, warn: false
  alias AocElixir.Solutions.Y26.Day09, as: Solution, warn: false
  use ExUnit.Case, async: true

  defp solve(input, part) do
    problem =
      input
      |> Input.as_file()
      |> Solution.parse(part)

    apply(Solution, part, [problem])
  end

  test "part one example" do
    input = ~S"""
    F-7
    |#|
    L-J
    """

    assert 50104 == solve(input, :part_one)
  end

  test "larger part 1" do
    input = ~S"""
    ..........
    .|.F..|...
    ..|....-..
    ...L.F-..J
    L...#...-.
    .....-...|
    ..7#L..|..
    |.........
    ..||..-.-.
    ..........
    """

    # The completed board
    _sol = ~S"""
    F7F-.....7
    |||F..|L..
    ..||FJL-..
    ...LJF-..J
    L..7#L..-7
    F..JF-.F7|
    |F7#L..|||
    |||F...JLJ
    ||||..---7
    LJLJL----J
    """

    assert 1_853_455 == solve(input, :part_one)
  end

  # @tag :solution
  # @part_one_solution CHANGE_ME
  #
  # test "part one solution" do
  #   assert {:ok, @part_one_solution} == AoC.run(2026, 9, :part_one)
  # end

  # test "part two example" do
  #   input = ~S"""
  #   This is an
  #   example input.
  #   replace with
  #   an example from
  #   the AoC website.
  #   """
  #
  #   assert CHANGE_ME == solve(input, :part_two)
  # end

  # @part_two_solution CHANGE_ME
  #
  # test "part two solution" do
  #   assert {:ok, @part_two_solution} == AoC.run(2026, 9, :part_two)
  # end
end
