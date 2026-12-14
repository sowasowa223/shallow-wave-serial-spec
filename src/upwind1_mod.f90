!> Component upwind1 0.2.0: first-order upwind advection.
!> spec/component/dynamics/shallow_water/upwind1/controlled_spec.md
module upwind1_mod
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none
  private
  integer, parameter, public :: dp = real64
  public :: upwind1__advect

contains

  subroutine upwind1__advect(nx, ny, dx, dy, ie, iw, jn, js, u, v, q, a, guard_pass)
    integer, intent(in) :: nx
    integer, intent(in) :: ny
    real(dp), intent(in) :: dx
    real(dp), intent(in) :: dy
    integer, intent(in) :: ie(nx)
    integer, intent(in) :: iw(nx)
    integer, intent(in) :: jn(ny)
    integer, intent(in) :: js(ny)
    real(dp), intent(in) :: u(nx, ny)
    real(dp), intent(in) :: v(nx, ny)
    real(dp), intent(in) :: q(nx, ny)
    real(dp), intent(out) :: a(nx, ny)
    logical, intent(out) :: guard_pass
    integer :: i, j
    real(dp) :: gx, gy

    guard_pass = .false.
    if (nx < 3 .or. ny < 3) return
    if (.not. (dx > 0.0_dp) .or. .not. (dy > 0.0_dp)) return
    if (any(ie < 1) .or. any(ie > nx) .or. any(iw < 1) .or. any(iw > nx)) return
    if (any(jn < 1) .or. any(jn > ny) .or. any(js < 1) .or. any(js > ny)) return
    guard_pass = .true.

    do j = 1, ny
      do i = 1, nx
        if (u(i, j) >= 0.0_dp) then
          gx = (q(i, j) - q(iw(i), j)) / dx
        else
          gx = (q(ie(i), j) - q(i, j)) / dx
        end if
        if (v(i, j) >= 0.0_dp) then
          gy = (q(i, j) - q(i, js(j))) / dy
        else
          gy = (q(i, jn(j)) - q(i, j)) / dy
        end if
        a(i, j) = -u(i, j) * gx - v(i, j) * gy
      end do
    end do
  end subroutine upwind1__advect

end module upwind1_mod
