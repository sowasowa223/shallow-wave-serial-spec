!> Component ssprk2 0.2.0: two-stage SSP Runge-Kutta time update.
!> spec/component/dynamics/shallow_water/ssprk2/controlled_spec.md
module ssprk2_mod
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none
  private
  integer, parameter, public :: dp = real64
  public :: ssprk2__stage1
  public :: ssprk2__stage2

contains

  subroutine ssprk2__stage1(nx, ny, dt, h, u, v, rh, ru, rv, h_new, u_new, v_new, guard_pass)
    integer, intent(in) :: nx
    integer, intent(in) :: ny
    real(dp), intent(in) :: dt
    real(dp), intent(in) :: h(nx, ny)
    real(dp), intent(in) :: u(nx, ny)
    real(dp), intent(in) :: v(nx, ny)
    real(dp), intent(in) :: rh(nx, ny)
    real(dp), intent(in) :: ru(nx, ny)
    real(dp), intent(in) :: rv(nx, ny)
    real(dp), intent(out) :: h_new(nx, ny)
    real(dp), intent(out) :: u_new(nx, ny)
    real(dp), intent(out) :: v_new(nx, ny)
    logical, intent(out) :: guard_pass

    guard_pass = (nx >= 1 .and. ny >= 1 .and. dt > 0.0_dp)
    if (.not. guard_pass) return

    h_new = h + dt * rh
    u_new = u + dt * ru
    v_new = v + dt * rv
  end subroutine ssprk2__stage1

  subroutine ssprk2__stage2(nx, ny, dt, h, u, v, h_y, u_y, v_y, rh_y, ru_y, rv_y, &
                            h_new, u_new, v_new, guard_pass)
    integer, intent(in) :: nx
    integer, intent(in) :: ny
    real(dp), intent(in) :: dt
    real(dp), intent(in) :: h(nx, ny)
    real(dp), intent(in) :: u(nx, ny)
    real(dp), intent(in) :: v(nx, ny)
    real(dp), intent(in) :: h_y(nx, ny)
    real(dp), intent(in) :: u_y(nx, ny)
    real(dp), intent(in) :: v_y(nx, ny)
    real(dp), intent(in) :: rh_y(nx, ny)
    real(dp), intent(in) :: ru_y(nx, ny)
    real(dp), intent(in) :: rv_y(nx, ny)
    real(dp), intent(out) :: h_new(nx, ny)
    real(dp), intent(out) :: u_new(nx, ny)
    real(dp), intent(out) :: v_new(nx, ny)
    logical, intent(out) :: guard_pass

    guard_pass = (nx >= 1 .and. ny >= 1 .and. dt > 0.0_dp)
    if (.not. guard_pass) return

    h_new = 0.5_dp * h + 0.5_dp * (h_y + dt * rh_y)
    u_new = 0.5_dp * u + 0.5_dp * (u_y + dt * ru_y)
    v_new = 0.5_dp * v + 0.5_dp * (v_y + dt * rv_y)
  end subroutine ssprk2__stage2

end module ssprk2_mod
