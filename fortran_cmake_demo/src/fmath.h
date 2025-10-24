// src/fmath.h
#pragma once
#ifdef __cplusplus
extern "C"
{
#endif

    int f_add_int(int a, int b);
    void f_daxpy(int n, double alpha, const double *x, double *y);

#ifdef __cplusplus
}
#endif
