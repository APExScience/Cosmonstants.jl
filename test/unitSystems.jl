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
	end

	@testset "constants as properties of a unit system" begin
		getSpeedOfLight(U) = U.c_0
		for U ∈ (UnitlessSystem(), UnitfullSystem()), s ∈ (:c_0, :M☉, :c², :mₑc²)
			@test getproperty(U, s) === getproperty(getUnitSystemModule(U), s)
		end
		@test getUnitSystem(1.0).c_0 === Unitless.c_0
		@test getUnitSystem(1.0 * u"m").c_0 === Unitfull.c_0
		@test @inferred(getSpeedOfLight(UnitlessSystem())) === Unitless.c_0
		@test @inferred(getSpeedOfLight(UnitfullSystem())) === Unitfull.c_0
		@test_throws UndefVarError UnitlessSystem().notAConstant
	end

	@testset "instances of the unit systems" begin
		@test Cosmonstants.ɄnitSys === UnitlessSystem()
		@test Cosmonstants.UnitSys === UnitfullSystem()
		for s ∈ (:ɄnitSys, :UnitSys)
			@test Base.ispublic(Cosmonstants, s) && ! Base.isexported(Cosmonstants, s)
		end
	end

	@testset "unitless values are the stripped S.I. unitfull values" begin
		@test Unitless.c_0 == ustrip(Unitfull.c_0)
		@test Unitless.M☉ == ustrip(Unitfull.M☉)
	end

end
