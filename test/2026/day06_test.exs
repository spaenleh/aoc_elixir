defmodule AocElixir.Solutions.Y26.Day06Test do
  alias AoC.Input, warn: false
  alias AocElixir.Solutions.Y26.Day06, as: Solution, warn: false
  use ExUnit.Case, async: true

  defp solve(input, part) do
    problem =
      input
      |> Input.as_file()
      |> Solution.parse(part)

    apply(Solution, part, [problem])
  end

  @tag :skip
  test "part one example" do
    input = ~S"""
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    assert "6" == solve(input, :part_one)
  end

  @tag :skip
  test "More layers part one" do
    input = ~S"""
    19-14,17
    17-3,19,11
    11-1,17,25
    25-4,11,24
    24-25,16
    16-4,20,24
    20-13,9,16
    13-2,20,22
    22-13,15
    15-2,21,22
    21-5,12,15
    12-7,21,23
    23-12,18
    18-7,23,10
    10-8,18,14
    14-3,10,19
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    assert "6" = solve(input, :part_one)
  end

  @tag :skip
  @part_one_solution "600"
  @tag :solution

  test "part one solution" do
    assert {:ok, @part_one_solution} == AoC.run(2026, 6, :part_one)
  end

  @tag :skip
  test "part two example" do
    input = ~S"""
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    assert "6" == solve(input, :part_two)
  end

  test "part two More layers" do
    input = ~S"""
    19-14,17
    17-3,19,11
    11-1,17,25
    25-4,11,24
    24-25,16
    16-4,20,24
    20-13,9,16
    13-2,20,22
    22-13,15
    15-2,21,22
    21-5,12,15
    12-7,21,23
    23-12,18
    18-7,23,10
    10-8,18,14
    14-3,10,19
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

    assert "6" = solve(input, :part_two)
  end

  # @part_two_solution CHANGE_ME
  #
  # test "part two solution" do
  #   assert {:ok, @part_two_solution} == AoC.run(2026, 6, :part_two)
  # end
end
