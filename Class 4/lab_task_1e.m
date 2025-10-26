p0s = [1 -1 0.5];
tol = 1e-8;

f = @(x) (x - sin(x));
derivative = @(x) (1 - cos(x));

exact_root = 0;
m = 3; % multiplicity of the root

for i=1:length(p0s)
    p0 = p0s(i);
    [root, num_iterations] = modified_newton(f, derivative, p0, tol, m);
    
    if num_iterations == 0
        disp("Divergence")
    else
        fprintf("Computed root is %.6e\n", root)
        disp("Absolute error with true root is " + abs(exact_root - root))
        disp("Number of iterations taken is " + num_iterations)
    end
end