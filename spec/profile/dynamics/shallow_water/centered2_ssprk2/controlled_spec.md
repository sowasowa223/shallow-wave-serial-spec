# Controlled Spec: centered2_ssprk2 (profile spec)

[日本語](controlled_spec.ja.md) · English

## 0. Meta information
- `spec_id`: `centered2_ssprk2`
- `spec_version`: `0.2.0`
- `status`: `controlled_draft`
- `spec_kind`: `profile`
- `domain`: `dynamics`
- `family`: `shallow_water`

## 1. Selected components and compatibility ranges
[deps.yaml](deps.yaml) is the machine-readable form of this list.

| role | `component` | constraint |
|---|---|---|
| right-hand side | [primitive_rhs](../../../../component/dynamics/shallow_water/primitive_rhs/controlled_spec.md) | `>=0.2.0 <0.3.0` |
| boundary | [periodic](../../../../component/dynamics/shallow_water/periodic/controlled_spec.md) | `>=0.2.0 <0.3.0` |
| space (advection) | [centered2](../../../../component/dynamics/shallow_water/centered2/controlled_spec.md) | `>=0.2.0 <0.3.0` |
| time | [ssprk2](../../../../component/dynamics/shallow_water/ssprk2/controlled_spec.md) | `>=0.2.0 <0.3.0` |

## 2. Application conditions
Adoption is explicit: a `problem` names this profile in its run-time configuration; there is no automatic selection. Adopt only for a two-dimensional, uniform Cartesian, flat-bottom, doubly periodic, serial problem whose prognostic variables are surface displacement and horizontal velocities (`problem` `pulse`).

## 3. Numerical constraints and order
- Advection: `centered2__advect`, applied to each of `h`, `u`, `v` with the velocities of the same stage state.
- Time integration: two evaluations of the right-hand side per step, interleaved with `ssprk2__stage1` and `ssprk2__stage2` (`ssprk2` §3); the second evaluation recomputes every spatial term from the intermediate state.
- Boundary: the neighbor tables of `periodic__neighbors`, computed once at initialization.
- Second order in time; with centered advection it is still not dissipative, but its growth per step is of order `(c dt k)⁴` instead of `(c dt k)²`.

## 4. Fallback rules
Selecting an unknown profile ID, a profile version the executable does not implement, or a profile the executable has not implemented is an error detected at initialization, before any output is created. Automatic substitution of another profile or version is forbidden.

## 5. Traceability
The executable records `profile_id`, `profile_version` and the ID and version of every selected component as NetCDF global attributes (problem `pulse` §7).
