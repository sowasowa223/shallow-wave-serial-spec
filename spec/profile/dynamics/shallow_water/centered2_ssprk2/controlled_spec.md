# centered2_ssprk2

`spec_kind=profile` · `spec_version=0.1.0` · `status=controlled_draft`

## 1. Components and compatibility

[deps.yaml](deps.yaml) · [primitive_rhs](../../../../component/dynamics/shallow_water/primitive_rhs/controlled_spec.md) · [periodic](../../../../component/dynamics/shallow_water/periodic/controlled_spec.md) · [centered2](../../../../component/dynamics/shallow_water/centered2/controlled_spec.md) · [ssprk2](../../../../component/dynamics/shallow_water/ssprk2/controlled_spec.md)

## 2. Application conditions

Two dimensions, uniform Cartesian grid, flat bottom, periodic in both directions, serial execution. Prognostic variables are surface displacement and horizontal velocities.

## 3. Numerical constraints and order

Time operator `ssprk2` supplies each stage state to the RHS. Each evaluation applies the periodic boundary and uses `centered2` to compute the RHS over the whole grid. Diagnose the final state after all stages.

## 4. Fallback rules

Reject unknown IDs, incompatible versions or unimplemented selections at initialization. Automatic substitution is forbidden.

## 5. Traceability

Record profile_id, profile_version, space_id and time_id as NetCDF global attributes.
