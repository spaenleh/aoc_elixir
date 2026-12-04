defmodule AocElixir.VectorTest do
  use ExUnit.Case, async: true
  alias AocElixir.Vector

  describe "norme" do
    @describetag :norme
    test "null vector" do
      assert 0 == Vector.norm(%Vector{})
    end

    test "just x axis" do
      assert 1 == Vector.norm(%Vector{x: 1, y: 0})
    end

    test "just y axis" do
      assert 2 == Vector.norm(%Vector{x: 0, y: 2})
    end

    test "negative vector" do
      assert :math.sqrt(2) == Vector.norm(%Vector{x: -1, y: -1})
    end
  end
end
