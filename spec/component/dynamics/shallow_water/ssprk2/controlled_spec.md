# Controlled Spec: two-stage strong-stability-preserving Runge–Kutta time update (component spec)

[日本語](controlled_spec.ja.md) · English

## 0. Meta information
- `spec_id`: `ssprk2`
- `spec_version`: `0.2.0`
- `status`: `controlled_draft`
- `spec_kind`: `component`
- `domain`: `dynamics`
- `family`: `shallow_water`

## 1. Responsibility and scope
This `component` performs the two state updates of the second-order SSP Runge–Kutta method (Heun's method in Shu–Osher form) for the state `Q = (h, u, v)`. It is a two-stage time component: its stage protocol (§3) interleaves two right-hand-side evaluations, made by the caller, with its two operations. It evaluates no right-hand side and applies no boundary.

## 2. Input/output contract
`ssprk2__stage1` has the arguments of `euler__advance` and returns the intermediate state `Y` in `h_new`, `u_new`, `v_new`. `ssprk2__stage2` takes `nx`, `ny`, `dt`, the old state `h`, `u`, `v`, the intermediate state `h_y`, `u_y`, `v_y`, its right-hand side `rh_y`, `ru_y`, `rv_y`, and returns `h_new`, `u_new`, `v_new` and `guard_pass`. Every field is `nx` × `ny`.

**Published signatures.** Exactly as listed in §5.1, in that order. The outputs are separate arrays from the inputs.

## 3. Operation definition
Stage protocol, for one step from `Qⁿ` to `Qⁿ⁺¹`:
1. the caller evaluates `R⁰ = R(Qⁿ)`;
2. `ssprk2__stage1(Qⁿ, R⁰)` returns $Y = Q^{n} + \Delta t\,R^{0}$;
3. the caller evaluates `R¹ = R(Y)`, which recomputes every spatial term (including the boundary neighbors) from `Y`;
4. `ssprk2__stage2(Qⁿ, Y, R¹)` returns, at every cell and for each variable,
$$
q^{n+1}=\tfrac12\,q^{n}+\tfrac12\left(y+\Delta t\,r^{1}\right)
$$

For the test equation `R(Q) = λQ` one step multiplies `Q` by `1 + z + z²/2`, `z = λΔt`.

## 4. Failure conditions and constraints
For both operations, invalid input, for which `guard_pass` is false: `nx<1`, `ny<1`, `dt<=0`.

## 5. Public API and compatibility
The published operations are `ssprk2__stage1` and `ssprk2__stage2`. Any change to §5.1 or to the stage protocol is released under a new `MINOR` version.

### 5.1 Canonical interface block
```yaml
module_parameters:
- {name: dp, value: float64}
types: []
procedures:
- kind: subroutine
  name: ssprk2__stage1
  args:
  - {name: nx, rank: 0, intent: in, spec: {type: integer}}
  - {name: ny, rank: 0, intent: in, spec: {type: integer}}
  - {name: dt, rank: 0, intent: in, spec: {type: real, kind: dp}}
  - {name: h, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: rh, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: ru, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: rv, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: h_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: guard_pass, rank: 0, intent: out, spec: {type: logical}}
- kind: subroutine
  name: ssprk2__stage2
  args:
  - {name: nx, rank: 0, intent: in, spec: {type: integer}}
  - {name: ny, rank: 0, intent: in, spec: {type: integer}}
  - {name: dt, rank: 0, intent: in, spec: {type: real, kind: dp}}
  - {name: h, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: h_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: rh_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: ru_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: rv_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: h_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: guard_pass, rank: 0, intent: out, spec: {type: logical}}
```

## 6. Prohibitions
Forbid evaluating a right-hand side, a spatial operator or a boundary inside this component; forbid reusing `R⁰` in place of `R¹`; forbid other stage weights or a third stage.

## 7. Traceability
The executable records `time_id=ssprk2` and `time_version` (this version) in its output when the selected profile uses this component (problem `pulse` §7).

## 8. Tests reference
`tests.md` in this directory, `test_profile_version` `0.2.0`.
