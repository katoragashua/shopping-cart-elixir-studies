defmodule ShoppingCart do
  @moduledoc """
  Documentation for `ShoppingCart`.
  """
  @doc """
  Adds an item to the shopping cart.
  """
  def add_item(cart, product_name, amount, inventory) do
    case InventoryManager.get_product(inventory, product_name) do
      nil ->
        {:error, "Product not found in inventory."}

      %Product{} = product when product.quantity >= amount ->
        item = %{
          name: product.name,
          price: product.price,
          quantity: amount
        }

        new_cart = [item | cart]

        new_inventory = InventoryManager.update_inventory(inventory, product_name, amount)

        {:ok, new_cart, new_inventory}

      _ ->
        {:error, "Insufficient stock for the product."}
    end

    # cart ++ [item]
    # [item | cart]
  end

  def remove_item(inventory, cart, product_name) do
    product_in_cart =
      cart
      |> Enum.find(fn product -> product.name == product_name end)

    case product_in_cart do
      nil ->
        {:error, "Product not found in cart"}

      _ ->
        new_cart = List.delete(cart, product_in_cart)

        new_inventory =
          inventory
          |> Enum.map(fn product ->
            if product.name == product_name,
              do: %{product | quantity: product.quantity + product_in_cart.quantity},
              else: product
          end)

        {:ok, new_cart, new_inventory}
    end
  end

  # def remove_first(cart) do
  #   List.delete_at(cart, 0)
  # end

  def remove_first([_head | tail]) do
    tail
  end

  # def get_first(cart) do
  #   List.first(cart)
  # end

  def get_first([head | _tail]) do
    head
  end

  def get_last(cart) do
    List.last(cart)
  end

  def get_total(cart, discount \\ 0) do
    # List.foldl(cart, 0, fn item, total -> item.price + total end)
    List.foldl(cart, 0, &(&1.price + &2))
    |> calculate_discount(discount)
  end

  # defp calculate_discount(total) when total > 100 do
  #   total * 0.1
  # end

  defp calculate_discount(total, discount) do
    total * ((100 - discount) / 100)
  end
end
