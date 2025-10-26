close all; clear all; clc;

x_mid = 0.05:0.1:0.95;
y_mid = [1.355 1.085 0.855 0.665 0.515 0.405 0.335 0.305 0.315 0.365];
derivative_mid = [-2.9 -2.5 -2.1 -1.7 -1.3 -0.9 -0.5 -0.1 0.3 0.7];

sum = 0;
h = x_mid(2) - x_mid(1);
n = length(x_mid);
exact_surface_area = 8.300965127751683;

g = @(y, deriv) (2 * pi * y * sqrt(1 + deriv^2));

for k=1:n
    sum = sum + g(y_mid(k), derivative_mid(k));
end

m_n = h * sum;

disp(m_n)
disp(abs(m_n - exact_surface_area))