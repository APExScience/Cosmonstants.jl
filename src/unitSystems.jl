export
	getUnitSystemModule


# ----------------------------------------------------------------------------------------------- #
#
# The dispatch layer (`UnitlessSystem`, `UnitfullSystem`, `getUnitSystem`, …) is provided by UnitToggler.jl.
# Here we only define the namespaces of constants for each unit system and connect them to it.
#
include("unitSystems/Unitfull.jl")
include("unitSystems/Unitless.jl")


# ----------------------------------------------------------------------------------------------- #
#
@doc """
	getUnitSystemModule(::Type{<: AbstractUnitSystem})
	getUnitSystemModule(::AbstractUnitSystem)

The module of constants for a unit system of UnitToggler.jl, given as a type or as an instance: `Unitless` for `UnitlessSystem`, with plain numbers in S.I. units, and `Unitfull` for `UnitfullSystem`, with `Unitful` quantities.
Formulas take their constants from it, so that one expression serves both systems: `getUnitSystemModule(U).c_0`, with `U = getUnitSystem(x)`.
"""
function getUnitSystemModule end

@inline getUnitSystemModule(::Type{UnitlessSystem}) = Unitless
@inline getUnitSystemModule(::Type{UnitfullSystem}) = Unitfull
@inline getUnitSystemModule(::UnitlessSystem) = Unitless
@inline getUnitSystemModule(::UnitfullSystem) = Unitfull


# ----------------------------------------------------------------------------------------------- #
