defmodule Pento.Catalog.ProductTest do
  use ExUnit.Case, async: true

  alias Pento.Catalog.Product

  describe "unit_price_changeset/2" do
    setup do
      product = %Product{
        name: "Pentominoes",
        description: "A super fun game!",
        unit_price: 15.0,
        sku: 100001
      }

      %{product: product}
    end

    test "allows a price decrease", %{product: product} do
      changeset = Product.unit_price_changeset(product, %{unit_price: 10.0})

      assert changeset.valid?
      assert changeset.changes.unit_price == 10.0
    end

    test "rejects a price increase", %{product: product} do
      changeset = Product.unit_price_changeset(product, %{unit_price: 20.0})

      refute changeset.valid?

      assert {"must be lower than the current price", []} =
               changeset.errors[:unit_price]
    end

    test "rejects the same price", %{product: product} do
      changeset = Product.unit_price_changeset(product, %{unit_price: 15.0})

      refute changeset.valid?
    end

    test "ignores changes to other fields", %{product: product} do
      attrs = %{
        unit_price: 10.0,
        name: "New name",
        description: "New description",
        sku: 999999
      }

      changeset = Product.unit_price_changeset(product, attrs)

      assert changeset.valid?
      assert changeset.changes == %{unit_price: 10.0}
    end

    test "rejects an invalid price type", %{product: product} do
      changeset = Product.unit_price_changeset(product, %{unit_price: "abc"})

      refute changeset.valid?
    end

    test "rejects a missing price", %{product: product} do
      changeset = Product.unit_price_changeset(product, %{})

      refute changeset.valid?
    end

    test "rejects a nil price", %{product: product} do
      changeset = Product.unit_price_changeset(product, %{unit_price: nil})

      refute changeset.valid?
    end
  end
end
