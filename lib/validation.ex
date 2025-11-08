defmodule Validation do
  def validate_required_fields(user_data) when is_integer(user_data.age) do
    required_fields = [:username, :email, :password, :age]
    # missing_fields = required_fields
    # |> Enum.filter(fn field -> Map.get(user_data, field, nil) == nil end)

    # missing_fields = required_fields
    # |> Enum.filter(&is_nil(Map.get(user_data, &1, nil)))

    # missing_fields = required_fields
    # |> Enum.filter(fn field -> Map.get(user_data, field, nil) in [nil, ""] end)
    # case missing_fields do
    #   [] -> {:ok, "All required fields are present."}
    #   _ -> {:error, "Missing required fields: #{Enum.join(missing_fields, ", ")}"}
    # end

    missing_fields =
      required_fields
      # or using the capture operator: Enum.filter(&Map.get(user_data, &1, nil) in [nil, ""])
      |> Enum.filter(fn field -> Map.get(user_data, field, nil) in [nil, ""] end)

    if(missing_fields == []) do
      {:ok, "All required fields are present."}
    else
      {:error, "Missing required fields: #{Enum.join(missing_fields, ", ")}"}
    end
  end

  def validate_required_fields(_user_data) do
    {:error, "Age must be an integer."}
  end

  def validate_email_format(email) do
    email_regex = ~r/^[\w._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/

    if Regex.match?(email_regex, email), [
      {:do, {:ok, "Email format is valid."}},
      {:else, {:error, "Invalid email format."}}
    ]
  end

  def validate_age(age) when is_integer(age) do
    min_age = 18

    cond do
      age < 0 ->
        {:error, "Age cannot be negative."}

      age < min_age ->
        {:error, "User must be at least #{min_age} years old."}

      true ->
        {:ok, "Age is valid."}
    end
  end

  def validate_age(age) when is_binary(age) do
    case Integer.parse(age) do
      {parsed_age, ""} -> validate_age(parsed_age)
      _-> {:error, "Age must be a valid integer."}
    end
  end

  def validate_age(_age) do
    {:error, "Age must be a valid integer."}
  end

  def register_user(user_data) do
    with {:ok, _} <- validate_required_fields(user_data),
         {:ok, _} <- validate_email_format(Map.get(user_data, :email, "")),
         {:ok, _} <- validate_age(Map.get(user_data, :age, 0)) do
      {:ok, "User registration was successful."}
    else
      {:error, reason} -> {:error, reason}
    end
  end
end
