defmodule AocElixir.BoardFixerTest do
  use ExUnit.Case, async: true

  alias AocElixir.BoardFixer

  @moduletag :board
  describe "compute_cost" do
    test "message" do
      board =
        BoardFixer.to_board(~S"""
        F-7
        |#|
        L-J
        """)

      assert 50104 ==
               BoardFixer.compute_print_cost(board)
    end
  end

  describe "fixer" do
    test "fix example" do
      input = ~S"""
      ...#..
      ......
      F...F.
      L..7..
      ......
      ...#..
      """

      sol = ~S"""
      F-7#F7
      L.....
      F..JF.
      L..7..
      F.....
      L-J#LJ
      """

      fixed_baord = BoardFixer.fix(BoardFixer.to_board(input)) |> BoardFixer.from_board()

      assert sol == fixed_baord
    end
  end
end
