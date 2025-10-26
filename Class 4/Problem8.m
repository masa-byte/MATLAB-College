p0 = 0.5;
tol = 1e-8;

derivative = @(x) (1 - cos(x));
f = @(x) (x - sin(x));

tic
[root, num_iterations] = newton(f, derivative, p0, tol);
time = toc;

exact_root = 0;

if num_iterations == 0
    disp("Divergence")
else
    disp("Time taken is " + time)
    disp("Computed root is " + root)
    disp("Absolute error with true root is " + abs(exact_root - root))
    disp("Number of iterations taken is " + num_iterations)
end