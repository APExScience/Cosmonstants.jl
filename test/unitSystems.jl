@testset "Test unit systems" begin

	@testset "unit system dispatch" begin
		@test getUnitSystemModule(UnitlessSystem()) == Unitless
		@test getUnitSystemModule(UnitfullSystem()) == Unitfull
		@test getUnitSystemModule(UnitlessSystem) == Unitless
		@test getUnitSystemModule(UnitfullSystem) == Unitfull
		@test getUnitSystemModule(getUnitSystem(1.)) == Unitless
		@test getUnitSystemModule(getUnitSystem(1. * u"m")) == Unitfull
	end

	@testset "constants through the module of a unit system" begin
		@test getUnitSystemModule(getUnitSystem(1.0)).c_0 == Unitless.c_0
		@test getUnitSystemModule(getUnitSystem(1.0 * u"m")).c_0 == Unitfull.c_0
		@test parentmodule(getUnitSystemModule) === Cosmonstants
		@test parentmodule(which(Base.getproperty, Tuple{UnitlessSystem, Symbol})) === Base
		@test parentmodule(which(Base.getproperty, Tuple{UnitfullSystem, Symbol})) === Base
	end

	@testset "unitless values are the stripped S.I. unitfull values" begin
		@test Unitless.c_0 == ustrip(Unitfull.c_0)
		@test Unitless.M☉ == ustrip(Unitfull.M☉)
	end

end
