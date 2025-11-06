defmodule ShoppingCart do
  @moduledoc """
  Documentation for `ShoppingCart`.
  """
  @doc """
  Adds an item to the shopping cart.
  """
  def add_item(cart, item = %{name: _, price: _}) do
    # cart ++ [item]
    [item | cart]
  end

  def remove_item(cart, item = %{name: _, price: _}) do
    List.delete(cart, item)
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
