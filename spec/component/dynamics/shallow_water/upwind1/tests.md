# Tests: upwind1 (L0)

[日本語](tests.ja.md) · English

## 0. Meta information
- `test_profile_id`: `upwind1_l0`
- `test_profile_version`: `0.2.0`
- `spec_ref`: `upwind1` `0.2.0`

## 1. Purpose
Verify the formula of §3 on a non-square grid with unequal spacings, a field that is nonlinear in both indices and jumps across the periodic seam, and velocities of both signs (and zero) in both directions; verify the behavior under velocity reversal; verify that a uniform field is not advected; and verify each guard of §4.

## 2. Inputs
All normal cases use `nx=4`, `ny=3`, `dx=2.0`, `dy=4.0` and the tables of `periodic__neighbors(4, 3)`: `ie=[2,3,4,1]`, `iw=[4,1,2,3]`, `jn=[2,3,1]`, `js=[3,1,2]`.

- `l0_mixed`: `q(i,j) = i² + 10 j² + i j`, `u(i,j) = (i - 2.5)(1 + 0.1 j)`, `v(i,j) = (j - 2)(1 + 0.2 i)`. The values are
<!-- BEGIN GENERATED: adv_inputs -->

| q | i=1 | i=2 | i=3 | i=4 |
|---|---|---|---|---|
| j=3 | 94.0 | 100.0 | 108.0 | 118.0 |
| j=2 | 43.0 | 48.0 | 55.0 | 64.0 |
| j=1 | 12.0 | 16.0 | 22.0 | 30.0 |

| u | i=1 | i=2 | i=3 | i=4 |
|---|---|---|---|---|
| j=3 | -1.9500000000000002 | -0.65 | 0.65 | 1.9500000000000002 |
| j=2 | -1.7999999999999998 | -0.6 | 0.6 | 1.7999999999999998 |
| j=1 | -1.6500000000000001 | -0.55 | 0.55 | 1.6500000000000001 |

| v | i=1 | i=2 | i=3 | i=4 |
|---|---|---|---|---|
| j=3 | 1.2 | 1.4 | 1.6 | 1.8 |
| j=2 | 0 | 0 | 0 | 0 |
| j=1 | -1.2 | -1.4 | -1.6 | -1.8 |

<!-- END GENERATED: adv_inputs -->
- `l0_reversed`: `q` of `l0_mixed`, velocities `-u`, `-v` of `l0_mixed`.
- `l0_uniform`: `q(i,j) = 7.0`, velocities of `l0_mixed`.
- `l0_dx0`: `l0_mixed` with `dx = 0.0`.
- `l0_dy_negative`: `l0_mixed` with `dy = -4.0`.
- `l0_nx2`: `nx=2`, `ny=3`, `ie=iw=[2,1]`, tables in `y` as above, every field `1.0`.
- `l0_bad_table`: `l0_mixed` with `ie(4) = 5`.

Before the call every element of `a` holds `-999.0`.

## 3. Tests
Tolerance for array comparisons: `atol = 1e-12`, `rtol = 1e-13`.

- `l0_mixed_formula_pass` (`l0_mixed`): `guard_pass` is true and `a` equals
<!-- BEGIN GENERATED: upwind1_mixed -->

| a | i=1 | i=2 | i=3 | i=4 |
|---|---|---|---|---|
| j=3 | -9.45 | -15.6 | -23.800000000000004 | -34.05 |
| j=2 | 4.5 | 2.1 | -2.1 | -8.1 |
| j=1 | 12.6 | 12.85 | 11.55 | 8.7 |

<!-- END GENERATED: upwind1_mixed -->
- `l0_reversed_pass` (`l0_reversed`): `guard_pass` is true and `a` equals the table below. Reversing the velocity switches every cell to the other neighbor, so the result is not the negation of the `l0_mixed` result; the table below is what a conforming operator gives.
<!-- BEGIN GENERATED: upwind1_reversed -->

| a | i=1 | i=2 | i=3 | i=4 |
|---|---|---|---|---|
| j=3 | -1.1999999999999957 | -31.349999999999998 | -31.15 | -63.0 |
| j=2 | 18.9 | -1.5 | 2.6999999999999997 | -18.9 |
| j=1 | 39.45 | 28.299999999999997 | 36.6 | 24.75 |

<!-- END GENERATED: upwind1_reversed -->
- `l0_uniform_zero_pass` (`l0_uniform`): `guard_pass` is true and every element of `a` is exactly `0`.
- `l0_inputs_intact_pass` (`l0_mixed`): `u`, `v`, `q` and the tables after the call equal their values before the call, exactly.
- `l0_dx0_xfail` (`l0_dx0`), `l0_dy_negative_xfail` (`l0_dy_negative`), `l0_nx2_xfail` (`l0_nx2`), `l0_bad_table_xfail` (`l0_bad_table`): `guard_pass` is false.
