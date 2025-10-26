a = 0;
b = 1;
tol = 1e-15;
exact_root = 2 - sqrt(2);

tic
[root, num_iterations] = bisection(@f, a, b, tol);
toc

disp("Computed root is " + root)
disp("Absolute error with true root is " + abs(exact_root - root))
disp("Number of iterations taken is " + num_iterations)