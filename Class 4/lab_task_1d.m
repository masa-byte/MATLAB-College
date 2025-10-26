close all; clear all; clc;

f_sinx = @(x) (x - sin(x));
exact_root = 0;
tol = 1e-8;

p0 = -2;
p1 = 1;

[root, num_iterations] = secant(f_sinx, p0, p1, tol);

if num_iterations == 0
    disp("Divergence")
else
    disp("p0: " + p0 + " p1: " + p1)
    fprintf("Computed root is %.6e\n", root)
    disp("Absolute error with true root is " + abs(exact_root - root))
    disp("Number of iterations taken is " + num_iterations)
end

p0 = 1;
p1 = 2;

[root, num_iterations] = secant(f_sinx, p0, p1, tol);

if num_iterations == 0
    disp("Divergence")
else
    disp("p0: " + p0 + " p1: " + p1)
    fprintf("Computed root is %.6e\n", root)
    disp("Absolute error with true root is " + abs(exact_root - root))
    disp("Number of iterations taken is " + num_iterations)
end