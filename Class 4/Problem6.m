tol = 1e-14;
p0 = 1;

fa = @(x) (sqrt((x.^3 + 14 * x - 6) / 7));
fb = @(x) ((x.^3 + 14 * x - 6)/(7 * x));
fc = @(x) (6/(x.^2 - 7 * x + 14));
fd = @(x) ((2 * x.^3 - 7 * x^2 + 6)/(3 * x^2 - 14 * x + 14));

function evaluate(g, p0, tol)
    tic
    [root, num_iterations] = fixedpoint(g, p0, tol);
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
end

disp('Fa')
evaluate(fa, p0, tol)
disp('Fb')
evaluate(fb, p0, tol)
disp('Fc')
evaluate(fc, p0, tol)
disp('Fd')
evaluate(fd, p0, tol)