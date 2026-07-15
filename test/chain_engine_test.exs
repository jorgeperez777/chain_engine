defmodule ChainEngineTest do
  use ExUnit.Case
  doctest ChainEngine

  test "greets the world" do
    assert ChainEngine.hello() == :world
  end
end
