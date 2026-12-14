# Controlled Spec: first-order upwind advection (component spec)

[日本語](controlled_spec.ja.md) · English

## 0. Meta information
- `spec_id`: `upwind1`
- `spec_version`: `0.2.0`
- `status`: `controlled_draft`
- `spec_kind`: `component`
- `domain`: `dynamics`
- `family`: `shallow_water`

## 1. Responsibility and scope
This `component` evaluates the advection term `A(q) = -u ∂q/∂x - v ∂q/∂y` of one scalar field `q` by first-order upwind differences, on every interior cell. It is one of the interchangeable spatial operators selected by a `profile`; every spatial operator publishes the same signature (§5.1) under its own name. It computes advection only: pressure gradient, divergence, Coriolis and diffusion belong to `primitive_rhs`. It reaches neighbors only through the tables of `periodic`.

## 2. Input/output contract
Inputs: the extents `nx`, `ny`; the grid spacings `dx`, `dy` [m]; the neighbor tables `ie`, `iw` (length `nx`) and `jn`, `js` (length `ny`) as published by `periodic__neighbors`; the velocities `u`, `v` [m/s] and the advected field `q` (each `nx` × `ny`). Outputs: the advection tendency `a` (`nx` × `ny`, unit of `q` per second) and `guard_pass`.

**Published signature.** The published arguments are exactly, in this order: `nx`, `ny`, `dx`, `dy`, `ie`, `iw`, `jn`, `js`, `u`, `v`, `q`, `a`, `guard_pass` (§5.1). `a` is a separate output array: the operation never reads a cell it has written, and a caller may pass the same array as `q` and as `u` (or `v`).

## 3. Operation definition
The published operation is `upwind1__advect`. For every cell `(i, j)`, `i=1..nx`, `j=1..ny`,
$$
G^x_{i,j}=\begin{cases}(q_{i,j}-q_{iw(i),j})/dx & u_{i,j}\ge 0\\ (q_{ie(i),j}-q_{i,j})/dx & u_{i,j}<0\end{cases}\qquad
G^y_{i,j}=\begin{cases}(q_{i,j}-q_{i,js(j)})/dy & v_{i,j}\ge 0\\ (q_{i,jn(j)}-q_{i,j})/dy & v_{i,j}<0\end{cases}
$$
$$
a_{i,j}=-u_{i,j}\,G^x_{i,j}-v_{i,j}\,G^y_{i,j}
$$
A zero velocity takes the first branch (`>=`); its product is zero either way. The choice is made separately per cell and per direction from the velocity of that cell.

## 4. Failure conditions and constraints
Invalid input, for which `guard_pass` is false: `nx<3`, `ny<3`, `dx<=0`, `dy<=0`, or any entry of `ie`, `iw` outside `1..nx` or of `jn`, `js` outside `1..ny`. Field values are not checked.

## 5. Public API and compatibility
The only published operation is `upwind1__advect`. Any change to §5.1 is released under a new `MINOR` version. Every spatial operator component publishes the same argument list, so that a `profile` can exchange them without changing any caller.

### 5.1 Canonical interface block
```yaml
module_parameters:
- {name: dp, value: float64}
types: []
procedures:
- kind: subroutine
  name: upwind1__advect
  args:
  - {name: nx, rank: 0, intent: in, spec: {type: integer}}
  - {name: ny, rank: 0, intent: in, spec: {type: integer}}
  - {name: dx, rank: 0, intent: in, spec: {type: real, kind: dp}}
  - {name: dy, rank: 0, intent: in, spec: {type: real, kind: dp}}
  - {name: ie, rank: 1, intent: in, spec: {type: integer}, dims: [nx]}
  - {name: iw, rank: 1, intent: in, spec: {type: integer}, dims: [nx]}
  - {name: jn, rank: 1, intent: in, spec: {type: integer}, dims: [ny]}
  - {name: js, rank: 1, intent: in, spec: {type: integer}, dims: [ny]}
  - {name: u, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: q, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: a, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: guard_pass, rank: 0, intent: out, spec: {type: logical}}
```

## 6. Prohibitions
Forbid using both neighbors in one direction, choosing the branch from a velocity other than the cell's own, averaging velocities to faces, and any flux or conservative form. Forbid modulo arithmetic on indices in place of the neighbor tables.

## 7. Traceability
The executable records `space_id=upwind1` and `space_version` (this version) in its output when the selected profile uses this component (problem `pulse` §7).

## 8. Tests reference
`tests.md` in this directory, `test_profile_version` `0.2.0`.
