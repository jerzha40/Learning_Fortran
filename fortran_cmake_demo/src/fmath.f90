module fmath_mod
   use, intrinsic :: iso_c_binding
   implicit none
   private
   public :: f_add_int, f_daxpy
contains

   ! 有返回值的函数：按值传参 + C ABI
   function f_add_int(a, b) bind(C, name="f_add_int") result(r)
      integer(c_int), value :: a, b
      integer(c_int) :: r
      r = a + b
   end function f_add_int

   ! 子程序：y := alpha * x + y  （C 侧 double* 传进来）
   subroutine f_daxpy(n, alpha, x, y) bind(C, name="f_daxpy")
      integer(c_int), value :: n
      real(c_double),  value :: alpha
      real(c_double) :: x(*), y(*)   ! 用 (*) 与 C 指针可互操作
      integer :: i
      do i = 1, n
         y(i) = alpha * x(i) + y(i)
      end do
   end subroutine f_daxpy

end module fmath_mod
