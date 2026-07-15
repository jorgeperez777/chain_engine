# ChainEngine

**TODO: Add description**

## Installation

If [available in Hex](https://hex.pm/docs/publish), the package can be installed
by adding `chain_engine` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:chain_engine, "~> 0.1.0"}
  ]
end
```

## Running the Project

To run the project and generate chains interactively, follow these steps in your terminal:

1. **Navigate to the project folder:**
   ```bash
   cd chain_engine
   ```

2. **Start the interactive Elixir shell with the project compiled:**
   ```bash
   iex -S mix
   ```

3. **Execute the chain generator:**
   Assuming your code is inside a module named `ChainEngine`, call the function like this:
   ```elixir
   ChainEngine.init_chain()
   ```

Documentation can be generated with [ExDoc](https://github.com/elixir-lang/ex_doc)
and published on [HexDocs](https://hexdocs.pm). Once published, the docs can
be found at <https://hexdocs.pm/chain_engine>.
