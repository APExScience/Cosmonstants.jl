export
	getUnitSystemModule

public
	ɄnitSys,
	UnitSys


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
For an instance, `U.c_0` is a shorthand for the same constant.
"""
@inline getUnitSystemModule(::Type{UnitlessSystem}) = Unitless
@inline getUnitSystemModule(::Type{UnitfullSystem}) = Unitfull
@inline getUnitSystemModule(::UnitlessSystem) = Unitless
@inline getUnitSystemModule(::UnitfullSystem) = Unitfull


# ----------------------------------------------------------------------------------------------- #
#
# Shorthand for the constants of a unit system: `U.c_0` is `getUnitSystemModule(U).c_0`.
#
# This is deliberate type piracy: `Base.getproperty` belongs to Base and the types to UnitToggler.jl.
# It is harmless as long as the types have no fields and no other package defines these two methods.
#
@inline Base.getproperty(::UnitlessSystem, s::Symbol) = getproperty(Unitless, s)
@inline Base.getproperty(::UnitfullSystem, s::Symbol) = getproperty(Unitfull, s)


# ----------------------------------------------------------------------------------------------- #
#
@doc """
	ɄnitSys

The unitless system, `UnitlessSystem()`, whose constants are plain numbers in S.I. units (e.g., `ɄnitSys.c_0`).
It is public but not exported, since several packages define a constant of the same name; bring it into scope with `using Cosmonstants: ɄnitSys`.
"""
const ɄnitSys = UnitlessSystem()


@doc """
	UnitSys

The unitful system, `UnitfullSystem()`, whose constants are `Unitful` quantities (e.g., `UnitSys.c_0`).
It is public but not exported, since several packages define a constant of the same name; bring it into scope with `using Cosmonstants: UnitSys`.
"""
const UnitSys = UnitfullSystem()


# ----------------------------------------------------------------------------------------------- #
