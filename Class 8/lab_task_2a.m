close all; clear all; clc;

x = [0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1];
y = [1.5 1.21 0.96 0.75 0.58 0.45 0.36 0.31 0.3 0.33 0.4];
derivative_x = [-3.1 -2.7 -2.3 -1.9 -1.5 -1.1 -0.7 -0.3 0.1 0.5 0.9];

sum = 0;
h = x(2) - x(1);
n = length(x);
exact_surface_area = 8.300965127751683;

g = @(y, deriv) (2 * pi * y * sqrt(1 + deriv^2));

for k=1:n
    if k == 1 || k == n
        sum = sum + g(y(k), derivative_x(k));
    else
        sum = sum + 2 * g(y(k), derivative_x(k));
    end
end

t_n = (h / 2) * sum;

disp(t_n)
disp(abs(t_n - exact_surface_area))