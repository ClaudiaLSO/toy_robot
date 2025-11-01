defmodule ToyRobot.CommandInterpreter do
  @doc """
  Interpreta comandos de uma lista de comandos, preparando-os para serem executados

  ## Exemplo

  ### Comandos válidos

    iex> alias ToyRobot.CommandInterpreter
    ToyRobot.CommandInterpreter
    iex> commands = ["PLACE 1,2,NORTH", "MOVE", "LEFT", "RIGHT", "REPORT"]
    ["PLACE 1,2,NORTH", "MOVE", "LEFT", "RIGHT", "REPORT"]
    iex> commands |> CommandInterpreter.interpret()
    [
      {:place, %{x: 1, y: 2, facing: :north}},
      :move,
      :turn_left,
      :turn_right,
      :report
    ]

  ### Comandos inválidos
    iex> alias ToyRobot.CommandInterpreter
    ToyRobot.CommandInterpreter
    iex> commands = ["SPIN", "TWIRL", "EXTERMINATE"]
    ["SPIN", "TWIRL", "EXTERMINATE"]
    iex> commands |> CommandInterpreter.interpret()
    [
      {:invalid, "SPIN"},
      {:invalid, "TWIRL"},
      {:invalid, "EXTERMINATE"}
    ]
  """
  def interpret(commands) do
    Enum.map(commands, &do_interpret/1)
  end

  defp do_interpret("PLACE " <> rest) do
    with [x_str, y_str, facing_str] <- String.split(rest, ","),
         {x, ""} <- Integer.parse(x_str),
         {y, ""} <- Integer.parse(y_str),
         true <- facing_str in ["NORTH", "SOUTH", "EAST", "WEST"],
         facing <- String.downcase(facing_str) |> String.to_atom() do
      {:place, %{x: x, y: y, facing: facing}}
    else
      _ -> {:invalid, "PLACE " <> rest}
    end
  end

  defp do_interpret("MOVE") do
    :move
  end

  defp do_interpret("LEFT") do
    :turn_left
  end

  defp do_interpret("RIGHT") do
    :turn_right
  end

  defp do_interpret("REPORT") do
    :report
  end

  defp do_interpret(command) do
    {:invalid, command}
  end
end
