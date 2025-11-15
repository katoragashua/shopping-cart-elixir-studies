defmodule Product do
  defstruct [
    :name,
    :price,
    quantity: 0,
    reorder_level: 10,
    reorder_quantity: 20
  ]
end
