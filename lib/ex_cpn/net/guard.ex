defmodule ExCpn.Net.Guard do
  @moduledoc """
  A transition guard. `:local` guards are evaluated by `ExCpn.Expr`; `:shell`,
  `:http`, and `:retry` are delegated to the host. A `:retry` guard names another
  transition; the host holds that transition's attempt count and decides when
  the guard is true.
  """
  @enforce_keys [:target, :expr]
  defstruct [:target, :expr]
  @type target :: :local | :shell | :http | :retry
  @type t :: %__MODULE__{target: target, expr: String.t()}
end
