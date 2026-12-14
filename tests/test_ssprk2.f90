!> spec/component/dynamics/shallow_water/ssprk2/tests.md (ssprk2_l0 0.2.0)
program test_ssprk2
  use ssprk2_mod, only: dp, ssprk2__stage1, ssprk2__stage2
  use expected_ssprk2
  use expected_euler, only: time_inputs_h, time_inputs_u, time_inputs_v, time_inputs_rh, time_inputs_ru, &
                            time_inputs_rv, euler_general_h_new, euler_general_u_new, euler_general_v_new
  use testlib
  implicit none
  real(dp), parameter :: atol = 1e-15_dp, rtol = 1e-14_dp, lam = -0.4_dp
  real(dp) :: hn(3, 2), un(3, 2), vn(3, 2)
  real(dp) :: h1(2, 1), u1(2, 1), v1(2, 1), hy(2, 1), uy(2, 1), vy(2, 1), hn1(2, 1), un1(2, 1), vn1(2, 1)
  real(dp) :: e(3, 0), o1(3, 0), o2(3, 0), o3(3, 0)
  logical :: ok, ok1, ok2

  hn = -999.0_dp; un = -999.0_dp; vn = -999.0_dp
  call ssprk2__stage1(3, 2, 1200.0_dp, time_inputs_h, time_inputs_u, time_inputs_v, &
                      time_inputs_rh, time_inputs_ru, time_inputs_rv, hn, un, vn, ok)
  call check('l0_stage1_pass', ok .and. all_close(hn, euler_general_h_new, atol, rtol) .and. &
             all_close(un, euler_general_u_new, atol, rtol) .and. all_close(vn, euler_general_v_new, atol, rtol))

  hn = -999.0_dp; un = -999.0_dp; vn = -999.0_dp
  call ssprk2__stage2(3, 2, 1200.0_dp, time_inputs_h, time_inputs_u, time_inputs_v, &
                      ssprk2_stage2_inputs_h_y, ssprk2_stage2_inputs_u_y, ssprk2_stage2_inputs_v_y, &
                      ssprk2_stage2_inputs_rh_y, ssprk2_stage2_inputs_ru_y, ssprk2_stage2_inputs_rv_y, &
                      hn, un, vn, ok)
  call check('l0_stage2_pass', ok .and. all_close(hn, ssprk2_stage2_h_new, atol, rtol) .and. &
             all_close(un, ssprk2_stage2_u_new, atol, rtol) .and. all_close(vn, ssprk2_stage2_v_new, atol, rtol))

  ! l0_linear: full stage protocol with R(Q) = lambda Q.
  h1(:, 1) = [1.0_dp, -2.0_dp]; u1(:, 1) = [0.25_dp, 4.0_dp]; v1(:, 1) = [3.0_dp, -0.5_dp]
  hy = -999.0_dp; uy = -999.0_dp; vy = -999.0_dp
  call ssprk2__stage1(2, 1, 0.5_dp, h1, u1, v1, lam * h1, lam * u1, lam * v1, hy, uy, vy, ok1)
  hn1 = -999.0_dp; un1 = -999.0_dp; vn1 = -999.0_dp
  call ssprk2__stage2(2, 1, 0.5_dp, h1, u1, v1, hy, uy, vy, lam * hy, lam * uy, lam * vy, hn1, un1, vn1, ok2)
  call check('l0_amplification_pass', ok1 .and. ok2 .and. all_close(hn1, 0.82_dp * h1, atol, rtol) .and. &
             all_close(un1, 0.82_dp * u1, atol, rtol) .and. all_close(vn1, 0.82_dp * v1, atol, rtol))

  call ssprk2__stage1(3, 2, 0.0_dp, time_inputs_h, time_inputs_u, time_inputs_v, &
                      time_inputs_rh, time_inputs_ru, time_inputs_rv, hn, un, vn, ok1)
  call ssprk2__stage2(3, 2, 0.0_dp, time_inputs_h, time_inputs_u, time_inputs_v, &
                      ssprk2_stage2_inputs_h_y, ssprk2_stage2_inputs_u_y, ssprk2_stage2_inputs_v_y, &
                      ssprk2_stage2_inputs_rh_y, ssprk2_stage2_inputs_ru_y, ssprk2_stage2_inputs_rv_y, &
                      hn, un, vn, ok2)
  call check('l0_dt0_xfail', .not. ok1 .and. .not. ok2)
  call ssprk2__stage1(3, 0, 1200.0_dp, e, e, e, e, e, e, o1, o2, o3, ok1)
  call ssprk2__stage2(3, 0, 1200.0_dp, e, e, e, e, e, e, e, e, e, o1, o2, o3, ok2)
  call check('l0_ny0_xfail', .not. ok1 .and. .not. ok2)

  call finish('ssprk2')
end program test_ssprk2
