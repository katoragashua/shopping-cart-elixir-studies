defmodule Reviews do
  def get_reviews() do
    [
      %{user: "Alice", rating: 5, comment: "Excellent product!", date: ~D[2024-06-15]},
      %{
        user: "Bob",
        rating: 4,
        comment: "Very good, but could be improved.",
        date: ~D[2024-06-16]
      },
      %{user: "Charlie", rating: 3, comment: "Average quality.", date: ~D[2024-06-17]},
      %{user: "Diana", rating: 2, comment: "Not what I expected.", date: ~D[2024-06-18]},
      %{user: "Eve", rating: 1, comment: "Very disappointed.", date: ~D[2024-06-19]}
    ]
  end

  # def get_reviews_count() do
  #   length(get_reviews())
  # end

  def get_reviews_count(reviews) do
    length(reviews)
  end

  def get_reviews_ratings(reviews) do
    reviews
    |> Enum.map(fn review -> review.rating end)
  end

  def get_average_rating(reviews) do
    #  sum = reviews |> Enum.map(fn review -> review.rating end) |> Enum.sum()
    #  sum / length(reviews)
    reviews
    |> Enum.map(fn review -> review.rating end)
    |> Enum.sum()
    # Note that: length(reviews) is the second argument passed to the Kernel./ function
    |> Kernel./(length(reviews))
  end

  def filter_rating(reviews, rating) do
    reviews
    |> Enum.filter(fn review -> review.rating >= rating end)
  end

  def sort_by_date(reviews) do
    # reviews
    # |> Enum.sort_by(fn review -> review.date end, {:desc, Date})
    reviews
    |> Enum.sort_by(fn review -> review.date end,  :desc)
  end

  def most_used_words(reviews) do
    reviews
    |> Enum.flat_map(fn review -> String.split(review.comment) end)
    |> Enum.map(&String.downcase/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_word, count} -> -count end)
    |> Enum.take(5)

    # reviews
    # |> Enum.map(&String.split(&1.comment))
    # |> List.flatten()
    # |> Enum.map(&String.downcase(&1))
    # |> Enum.frequencies()
    # |> Enum.sort_by(fn {_word, count} -> -count end) # -count signifies descending order uisng sort_by/2
    # |> Enum.take(5)
  end
end
