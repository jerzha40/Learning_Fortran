! 一个简单的 Fortran 程序，用于调试和演示模块化结构

module math_utils
contains
   !------------------------------------------
   ! 计算给定整数的平方
   !------------------------------------------
   integer function square(x)
      implicit none
      integer, intent(in) :: x
      square = x*x
   end function square

   !------------------------------------------
   ! 计算前 n 个整数的平方和
   !------------------------------------------
   integer function sum_of_squares(n)
      implicit none
      integer, intent(in) :: n
      integer :: i
      sum_of_squares = 0
      do i = 1, n
         sum_of_squares = sum_of_squares + square(i)
      end do
   end function sum_of_squares
end module math_utils

program debug_demo
   use math_utils
   implicit none

   integer :: n, result

   print *, "请输入一个正整数 n："
   ! read *, n
   n = 10

   if (n <= 0) then
      print *, "输入必须为正整数。"
      stop
   end if

   print *, "正在计算 1 到", n, "的平方和..."
   result = sum_of_squares(n)

   print *, "结果为：", result
   print *, "程序执行完毕。"
end program debug_demo
