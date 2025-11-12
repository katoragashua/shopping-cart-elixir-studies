defmodule InventoryManager do
  def get_product(inventory, name) do
    inventory
    |> Enum.find(&(&1.name == name))
  end

  """
  Using recursion
  """

  # def get_product(inventory, name) do
  #   find_product(inventory, name)
  # end

  # defp find_product([], _name), do: nil

  # defp find_product([%{name: product_name} = product | _tail], name) when product_name == name, do: product

  # defp find_product([_head | tail], name), do: find_product(tail, name)

  def update_inventory(inventory, name, amount) do
    inventory
    |> Enum.map(fn product ->
      if product.name == name, do: %{product | quantity: product.quantity - amount}, else: product
    end)
  end

  def restock(inventory) do
    inventory
    |> Enum.map(fn product ->
      if product.quantity < product.reorder_level,
        do: %{product | quantity: product.quantity + product.reorder_quantity},
        else: product
    end)
  end
end
