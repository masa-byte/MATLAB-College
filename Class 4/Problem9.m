p0 = 0;
p1 = 1;
tol = 1e-14;

tic
[root, num_iterations] = secant(@f, p0, p1, tol);
time = toc;

exact_root = 2 - sqrt(2);

if num_iterations == 0
    disp("Divergence")
else
    disp("Time taken is " + time)
    disp("Computed root is " + root)
    disp("Absolute error with true root is " + abs(exact_root - root))
    disp("Number of iterations taken is " + num_iterations)
end