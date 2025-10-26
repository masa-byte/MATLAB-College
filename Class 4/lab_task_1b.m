close all; clear all; clc;

f_sinx = @(x) (x - sin(x));
exact_root = 0;

a = -2;
b = 1;
tol = 1e-8;

[root, num_iterations] = bisection(f_sinx, a, b, tol);

disp("a: " + a + " b: " + b)
fprintf("Computed root is %.6e\n", root)
disp("Absolute error with true root is " + abs(exact_root - root))
disp("Number of iterations taken is " + num_iterations)

