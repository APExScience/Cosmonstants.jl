# Change Log


---
## 1.5.2 - 2026-12-27

### General
- Add instructions for agentic workflows.
- Require UnitToggler.jl 0.4, which no longer defines `ɄnitSys` and `UnitSys`.
- The examples in the documentation write quantities as `1.0 * u"kg"` instead of `1.0u"kg"`.

### Unit systems
- The constants of a unit system are again available as its properties, as before 1.5.1: `U.c_0` is a shorthand for `getUnitSystemModule(U).c_0`, for an instance `U` of `UnitlessSystem` or `UnitfullSystem`.
- New public, unexported constants `ɄnitSys = UnitlessSystem()` and `UnitSys = UnitfullSystem()`, so that, e.g., `Cosmonstants.ɄnitSys.c_0` works. They replace those of UnitToggler.jl, removed in its version 0.4.0.


---
## 1.5.1 - 2026-12-24

### Unit systems
- **Breaking:** `getUnitSystemModule` is a function of Cosmonstants.jl, exported, because UnitToggler.jl no longer provides it; its methods are unchanged.
- **Breaking:** the properties of a unit system are no longer forwarded to its module, since the two methods of `Base.getproperty` for `UnitlessSystem` and `UnitfullSystem` were type piracy: write `getUnitSystemModule(U).c_0` instead of `U.c_0`.


---
## 1.5.0 - 2026-12-03
- The unit toggler (`UnitlessSystem`, `UnitfullSystem`, `getUnitSystem`, `getUnitSystemModule`) now comes from the stand-alone package [UnitToggler.jl](https://github.com/rafaelab/UnitToggler.jl), which is re-exported; Cosmonstants.jl only provides the `Unitfull`/`Unitless` modules and implements `getUnitSystemModule` for them. This also brings `unitifyQuantity` and `@unitToggler`.
- Requires Julia 1.11 (uses `[sources]` for UnitToggler.jl).
- Add `PlanckTemperature` (T_Pl), `SchwingerMagneticField` (B_S), `SchwingerElectricField` (E_S), `ComptonWavelength` (λ_C), derived from existing constants.
- Add `ClassicalElectronRadius` (r_e, CODATA 2022), `NeutronLifeTime` (τ_n, PDG 2024) and `EddingtonLuminosity` (L_Edd, for one solar mass, from GM☉).


---
## 1.4.1 - 2026-12-02
- Arithmetic with derived constants (Planck units, `ħc`, `G_F`, `M☉`, `u_CMB`, …) no longer recomputes their value in BigFloat on every operation; it is now allocation-free.
- `fullReference` resolves any PDG edition (`"PDG<year>"`), so particle masses keep a valid reference when Corpuscles.jl moves to a new PDG release.
- Add compat entries for `julia` (1.10) and `Test`; docs environment requires Julia 1.11 (it uses `[sources]`).


---
## 1.4.0 - 2026-12-01
- Fix `FermiCouplingConstant`: it is now G_F = G_F/(ħc)³ × (ħc)³ in J m³ (was multiplied by ħc only, with wrong units).
- Fix uncertainty of `ReducedFermiCouplingConstant` (was 1.6× too large); value now converted exactly from CODATA 2022.
- Fix `SolarRadius` (was 1000× too large); now the IAU 2015 nominal value 6.957e8 m.
- `EarthRadius` uses the exact IAU 2015 nominal value (no uncertainty).
- Add `NominalSolarMassParameter` (GM☉) and `NominalEarthMassParameter` (GM🜨) from IAU 2015; `SolarMass` and `EarthMass` are now derived from them and from CODATA 2022 G.
- Add `TemperatureCMB` (T_CMB); `EnergyDensityCMB` is now derived as a T_CMB⁴ (was 0.4% off, without uncertainty).
- `GravitationalFineStructureConstant` is now derived from G, m_p and ħc, with uncertainty.
- Update `SinWeinbergAngleSquared` to CODATA 2022 (0.22305(23)); state the on-shell scheme.
- State renormalisation schemes for quark masses and the scale for α_s.
- Particle masses now cite the PDG edition actually used by Corpuscles.jl (was hard-coded as PDG 2022).
- Fix the truncated IAU1976 reference and the PDG2022 DOI.

---
## 1.3.5 — 2026-11-27
- Fix minor bug in the definition of Planck energy.

---
## 1.3.4 — 2026-06-16
- Reexport UnitfulAstro.jl for handling astronomical units.
- Improve description of unit toggler in the documentation.

