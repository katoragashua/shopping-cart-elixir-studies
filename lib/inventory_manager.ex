defmodule InventoryManager do
  # def get_product(inventory, name) do
  #   inventory
  #   |> Enum.find(&(&1.name == name))
  # end

  # Using recursion

  def get_product(inventory, name) do
    find_product(inventory, name)
  end

  defp find_product([], _name), do: nil

  defp find_product([%Product{name: product_name} = product | _tail], name)
       when product_name == name,
       do: product

  defp find_product([_head | tail], name), do: find_product(tail, name)

  def update_inventory(inventory, name, amount) do
    inventory
    |> Enum.map(fn product ->
      if product.name == name, do: %{product | quantity: product.quantity - amount}, else: product
    end)
  end

  # def update_inventory([], _name, _amount), do: []

  # def update_inventory([%Product{name: name} = product | tail], name, amount) do
  #   updated_product = %{product | quantity: product.quantity - amount}
  #   [updated_product | update_inventory(tail, name, amount)]
  # end

  # def update_inventory([product | tail], name, amount) do
  #   [product | update_inventory(tail, name, amount)]
  # end

  def restock(inventory) do
    inventory
    |> Enum.map(fn product ->
      if product.quantity < product.reorder_level,
        do: %{product | quantity: product.quantity + product.reorder_quantity},
        else: product
    end)
  end
end

# inventory = [
#   %{
#     name: :apple,
#     price: 1.25,
#     quantity: 50,
#     reorder_level: 20,
#     reorder_quantity: 40
#   },
#   %{
#     name: :banana,
#     price: 0.75,
#     quantity: 80,
#     reorder_level: 30,
#     reorder_quantity: 60
#   },
#   %{
#     name: :orange,
#     price: 1.10,
#     quantity: 40,
#     reorder_level: 15,
#     reorder_quantity: 30
#   },
#   %{
#     name: :grape,
#     price: 2.50,
#     quantity: 25,
#     reorder_level: 10,
#     reorder_quantity: 20
#   },
#   %{
#     name: :mango,
#     price: 3.00,
#     quantity: 35,
#     reorder_level: 12,
#     reorder_quantity: 25
#   }
# ]
