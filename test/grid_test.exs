defmodule AocElixir.GridTest do
  use ExUnit.Case, async: true

  alias AocElixir.Grid

  describe "Grid where" do
    @describetag :grid
    test "empty grid" do
      assert [] == Grid.where([], "")
    end

    test "positions" do
      grid = [[".", "#"], [".", "."], ["#", "."]]

      assert [{1, 0}, {0, 2}] == Grid.where(grid, "#")
    end
  end
end
