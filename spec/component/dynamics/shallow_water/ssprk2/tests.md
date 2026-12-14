# Tests: ssprk2 (L0)

[日本語](tests.ja.md) · English

## 0. Meta information
- `test_profile_id`: `ssprk2_l0`
- `test_profile_version`: `0.2.0`
- `spec_ref`: `ssprk2` `0.2.0`

## 1. Purpose
Verify each stage operation separately, the amplification factor `1 + z + z²/2` of the full stage protocol on the test equation, and each guard of §4.

## 2. Inputs
- `l0_stage1`: the inputs of `l0_general` of `euler/tests.md` (`nx=3`, `ny=2`, `dt=1200.0`, `h(i,j) = 0.01 i - 0.02 j`, `u(i,j) = 0.1 j`, `v(i,j) = -0.05 i j`, `rh(i,j) = 1.0e-6 i j`, `ru(i,j) = -2.0e-6 i`, `rv(i,j) = 3.0e-6 j`), passed to `ssprk2__stage1`.
- `l0_stage2`: `ssprk2__stage2` with `nx=3`, `ny=2`, `dt=1200.0`, the old state `h`, `u`, `v` of `l0_stage1`, the intermediate state `h_y(i,j) = h(i,j) + 0.001 i`, `u_y(i,j) = u(i,j) - 0.002 j`, `v_y(i,j) = v(i,j) + 0.003`, and `rh_y(i,j) = -1.0e-6 j`, `ru_y(i,j) = 4.0e-6 i j`, `rv_y(i,j) = -5.0e-6 i`. The values are
<!-- BEGIN GENERATED: ssprk2_stage2_inputs -->

| h_y | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | -0.028999999999999998 | -0.018000000000000002 | -0.007000000000000002 |
| j=1 | -0.009000000000000001 | 0.002 | 0.012999999999999998 |

| u_y | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | 0.196 | 0.196 | 0.196 |
| j=1 | 0.098 | 0.098 | 0.098 |

| v_y | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | -0.097 | -0.197 | -0.29700000000000004 |
| j=1 | -0.047 | -0.097 | -0.14700000000000002 |

| rh_y | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | -2e-06 | -2e-06 | -2e-06 |
| j=1 | -1e-06 | -1e-06 | -1e-06 |

| ru_y | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | 8e-06 | 1.6e-05 | 2.4e-05 |
| j=1 | 4e-06 | 8e-06 | 1.2e-05 |

| rv_y | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | -5e-06 | -1e-05 | -1.5000000000000002e-05 |
| j=1 | -5e-06 | -1e-05 | -1.5000000000000002e-05 |

<!-- END GENERATED: ssprk2_stage2_inputs -->
- `l0_linear`: the old state of `l0_linear` of `euler/tests.md` (`nx=2`, `ny=1`, `dt=0.5`, `h = [1.0, -2.0]`, `u = [0.25, 4.0]`, `v = [3.0, -0.5]`) with `R(Q) = λQ`, `λ = -0.4`, `z = -0.2`. The test driver runs the stage protocol of §3: `R⁰ = λQⁿ`, `Y = ssprk2__stage1(Qⁿ, R⁰)`, `R¹ = λY` (computed by the driver as `-0.4 * Y` element by element), `Qⁿ⁺¹ = ssprk2__stage2(Qⁿ, Y, R¹)`.
- `l0_dt0`: `l0_stage1` and `l0_stage2` each with `dt=0.0`; `l0_ny0`: each with `ny=0`.

Before each call every element of the outputs holds `-999.0`.

## 3. Tests
Tolerance: `atol = 1e-15`, `rtol = 1e-14`.

- `l0_stage1_pass` (`l0_stage1`): `guard_pass` is true and the outputs equal the expected values of `l0_general_update_pass` of `euler/tests.md`.
- `l0_stage2_pass` (`l0_stage2`): `guard_pass` is true and
<!-- BEGIN GENERATED: ssprk2_stage2 -->

| h_new | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | -0.030699999999999998 | -0.020200000000000003 | -0.009700000000000002 |
| j=1 | -0.010100000000000001 | 0.0004000000000000001 | 0.010899999999999998 |

| u_new | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | 0.2028 | 0.2076 | 0.2124 |
| j=1 | 0.1014 | 0.1038 | 0.1062 |

| v_new | i=1 | i=2 | i=3 |
|---|---|---|---|
| j=2 | -0.1015 | -0.20450000000000002 | -0.30750000000000005 |
| j=1 | -0.051500000000000004 | -0.10450000000000001 | -0.15750000000000003 |

<!-- END GENERATED: ssprk2_stage2 -->
- `l0_amplification_pass` (`l0_linear`): both calls return `guard_pass` true and each value of `Qⁿ⁺¹` equals `(1 + z + z²/2) q = 0.82 q` of the corresponding old value.
- `l0_dt0_xfail`, `l0_ny0_xfail`: each of the two operations returns `guard_pass` false.
