// src/main.cpp
#include <iostream>
#include "fmath.h"

int main()
{
    int s = f_add_int(10, 32);
    std::cout << "f_add_int(10, 32) = " << s << "\n";

    const int n = 5;
    double x[n] = {1, 2, 3, 4, 5};
    double y[n] = {10, 10, 10, 10, 10};
    f_daxpy(n, 2.0, x, y); // y := 2*x + y

    std::cout << "y after daxpy: ";
    for (int i = 0; i < n; ++i)
        std::cout << y[i] << " ";
    std::cout << std::endl;
    return 0;
}
