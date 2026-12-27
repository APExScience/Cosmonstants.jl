# Cosmonstants.jl

Physical constants for astrophysics and high-energy physics, built on PhysicalConstants.jl (CODATA 2022), with particle masses from Corpuscles.jl and two parallel namespaces, `Unitfull` and `Unitless`, connected to the dispatch layer of UnitToggler.jl.
Since 1.5.0 the dispatch layer (`UnitlessSystem`, `UnitfullSystem`, `getUnitSystem`, `@unitToggler`, …) lives in UnitToggler.jl, which is re-exported; since 1.5.1 `getUnitSystemModule` belongs to Cosmonstants.jl, and since 1.5.2 (UnitToggler 0.4) so do the instances `ɄnitSys` and `UnitSys`.
Dependencies: PhysicalConstants, Corpuscles, Measurements, Unitful, UnitfulAstro, UnitToggler, Reexport (Measurements, Unitful, UnitfulAstro and UnitToggler are re-exported); Julia ≥ 1.11.
UnitToggler is taken from GitHub (`rev = "main"`) through `[sources]` in `Project.toml`.


## Layout

- `src/Cosmonstants.jl`: module, imports, `include`s; re-exports `Constants` and defines the short aliases (`c_0`, `M☉`, …, unexported) at top level by looping over `getListOfConstants()`.
- `src/types.jl`: the internal `UnitType = Union{AbstractQuantity, Units}`.
- `src/helper.jl`: `correspondingSymbol` (short alias of a constant, parsed from the first line of its `show` output, `Name (sym)`), `getListOfConstants` (exported names of `Constants` and `CODATA2022`, minus module names), the internal macro `@captureShowOutput`.
- `src/corpuscles.jl`: bridge to Corpuscles.jl: mass and uncertainty in kg (asymmetric uncertainties → the larger one, since Measurements.jl is symmetric), `pdgReferenceKey()` (reads the internal `Corpuscles._default_year`, falls back to `"PDG"`), and `@createConstantsForMasses`, which turns a `Particle` into a `@constant`.
- `src/references.jl`: `referencesDict` (keys such as `"CODATA2022"`, `"PDG2025"`, `"IAU2015"`, `"definition"`) and `fullReference`, which also resolves any `"PDG<year>"` generically.
- `src/constants.jl`: submodule `Constants`: re-exports every CODATA 2022 constant, then includes
  - `src/constants/extended.jl` (`DiracConstant`, `ħc`),
  - `src/constants/hep.jl` (particle masses from Corpuscles, Planck units, Schwinger fields, `r_e`, `λ_C`, `τ_n`, Fermi constant, Weinberg angle, `α_s`, `α_G`),
  - `src/constants/astro.jl` (IAU 2015 nominal `GM☉`, `GM🜨`, radii; `M☉`, `M🜨` derived from them and G; `L_Edd`; `T_CMB`, `u_CMB`).
- `src/unitSystems.jl`: includes `src/unitSystems/Unitfull.jl` (constants under their short aliases plus shorthands such as `c`, `c²`, `mₑc²`, `ħcˆ³`) and `src/unitSystems/Unitless.jl` (every numeric constant of `Unitfull` with `ustrip`, i.e. S.I. values, uncertainties dropped); defines and exports `getUnitSystemModule`, forwards the properties of a unit system to its module, and defines the public, unexported instances `ɄnitSys` and `UnitSys`.
- `test/runtests.jl` includes `physicalConstants.jl` (values, aliases, uncertainties across precisions), `physics.jl` (regression against CODATA/IAU/PDG values and uncertainty propagation), `corpuscles.jl`, `unitSystems.jl`, `registry.jl`.
- `docs/`: Documenter site (`index.md`, `listOfConstants.md`, `unitSystems.md`); `docs/Project.toml` points to the package through `[sources]`.
  `docs/make.jl` regenerates `docs/src/listOfConstants.md`, which is tracked: after adding or changing a constant, the regenerated table belongs in the same commit.


## Commands

- Tests: `julia --project=. --startup-file=no -e 'using Pkg; Pkg.test()'`
- Documentation: `julia --project=docs --startup-file=no -e 'using Pkg; Pkg.instantiate()'`, then `julia --project=docs --startup-file=no docs/make.jl` (output in `docs/build/`, which is ignored; `deploydocs` only pushes from CI).
- `Manifest.toml` is ignored at every level.


## Defining constants

- `@constant(Name, sym, "description", Float64 value, BigFloat value, unit, Float64 σ, BigFloat σ, "reference key")` exports `Name` and defines the unexported alias `sym`; `Unitfull`, `Unitless` and the documentation table pick up a new constant automatically through `getListOfConstants`.
  Exports in `hep.jl` are listed explicitly only for plain `const` aliases (`MassElectron`, …) and for names created by `@createConstantsForMasses`.
- Derived constants are written `@eval @derived_constant(Name, sym, "description [formula]", $(Float64 value), BigFloat value, unit, Float64 measurement, BigFloat measurement, "definition")`.
  The `$(…)` splice makes the Float64 value a literal: PhysicalConstants.jl inlines that argument into `Base.float`, so an unspliced expression would be recomputed in BigFloat on every arithmetic operation.
- The Float64 measurement of a derived constant is the BigFloat measurement converted, so that value and uncertainty agree exactly across precisions (`test/physicalConstants.jl` checks this for the Planck units).
- Propagate uncertainties through Measurements.jl from the most precise inputs (e.g. `GM☉` rather than `G M☉`); PhysicalConstants.jl does not track correlations, so where inputs are strongly correlated take the value directly from its source instead of deriving it (see the comment on `ClassicalElectronRadius`).
- Scheme-dependent quantities state their scheme and scale in the description (quark masses in MS-bar, on-shell Weinberg angle, `α_s` at a given scale).
- Every reference key must exist in `referencesDict` or match `PDG<year>`; never invent a reference, DOI or value: ask.
- Short aliases must be unique across `Constants` and `CODATA2022`, since they become `const`s in `Unitfull` and at top level.


## Design constraints

- The unit system is chosen by dispatch through UnitToggler (`getUnitSystemModule(getUnitSystem(x)).c_0`), never by `x isa Quantity` branches.
- `getUnitSystemModule` is the bridge between UnitToggler and the namespaces; `U.c_0` is a shorthand for `getUnitSystemModule(U).c_0`, for instances only.
  The two methods of `Base.getproperty` behind it are deliberate type piracy (removed in 1.5.1, restored in 1.5.2 because downstream packages such as ParticleInteractions.jl use them): keep them, and add no others on UnitToggler's types.
- `Unitless` values are the S.I. values of `Unitfull`; tests assert `Unitless.x == ustrip(Unitfull.x)`.
- Short aliases stay unexported, to keep the user's namespace clean; long names are exported.
- `correspondingSymbol` depends on the `show` format of PhysicalConstants.jl, and `pdgReferenceKey` on an internal field of Corpuscles.jl: an update of either can break them silently, so check these first when a dependency changes.
- Particle masses follow the PDG edition shipped by Corpuscles.jl, which can change with its minor releases; regression tests on masses should use tolerances that survive that.
- Style: tab indentation (`.editorconfig`), camelCase function names, sections separated by `# ---…--- #` rulers, `@doc """…"""` docstrings.


## Changelog and releases

- `CHANGELOG.md` uses one section per version, `## <version> - <yyyy-mm-dd>`, separated by `---`, grouped by `### <Area>` (older entries are flat lists), with **Breaking:** on breaking entries.
- `.github/workflows/Release.yml` creates a GitHub release `v<version>` on every push to `main` whose `Project.toml` version has no tag yet, taking the notes from the matching `## <version>` section; it fails if that section is missing or empty.
- Hence an unreleased `## [current]` section is never picked up by the release workflow: it must be renamed to the version in `Project.toml` before that version reaches `main`.
- CI (`CI.yml`) tests only the latest Julia 1 on Ubuntu, not the minimum 1.11; `Documentation.yml` builds and deploys to `gh-pages`.
