# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Pento.Repo.insert!(%Pento.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias Pento.Accounts
alias Pento.Accounts.Scope
alias Pento.Catalog

#Create and seed user for development
{:ok, user} = Accounts.register_user(%{
  email: "seed1@example.com",
  password: "password123passwoed123"
})

#Get the scope for the user
scope = Scope.for_user(user)

#Create sample products

products = [
  %{
    name: "Pentominoes",
    description: "A super fun game!",
    sku: 100001,
    unit_price: 15.0
  },
  %{
    name: "Chess",
    description: "A classic strategy board game",
    sku: 100002,
    unit_price: 25.0
  },
  %{
    name: "Sudoku",
    description: "A challenging number puzzle",
    sku: 100003,
    unit_price: 8.5
  },
  %{
    name: "Checkers",
    description: "A classic two-player board game",
    sku: 100004,
    unit_price: 12.0
  },
  %{
    name: "Backgammon",
    description: "A game of strategy and luck",
    sku: 100005,
    unit_price: 35.0
  },
  %{
    name: "Dominoes",
    description: "A traditional tile-based game",
    sku: 100006,
    unit_price: 10.0
  },
  %{
    name: "Rubik's Cube",
    description: "A colorful mechanical puzzle",
    sku: 100007,
    unit_price: 9.99
  },
  %{
    name: "Jigsaw Puzzle",
    description: "A 1000-piece puzzle",
    sku: 100008,
    unit_price: 18.5
  },
  %{
    name: "Tower of Hanoi",
    description: "A mathematical puzzle",
    sku: 100009,
    unit_price: 14.0
  },
  %{
    name: "Tangram",
    description: "A geometric puzzle with seven pieces",
    sku: 100010,
    unit_price: 11.5
  }
]

Enum.each(products, fn attrs ->
  {:ok, product} = Catalog.create_product(scope, attrs)
  IO.puts("Product created: #{product.name}")
end)
