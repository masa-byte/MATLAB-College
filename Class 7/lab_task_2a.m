close all; clear all; clc;

x = [0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1];
y = [1.5 1.21 0.96 0.75 0.58 0.45 0.36 0.31 0.3 0.33 0.4];

h = x(2) - x(1);

for k = 1:length(x)

    if k == 1
        derivative_approx = (- 3 * y(k) + 4 * y(k + 1) - y(k + 2)) / (2 * h);
    elseif k == length(x)
        derivative_approx = (3 * y(k) - 4 * y(k - 1) + y(k - 2)) / (2 * h);
    else
        derivative_approx = (y(k + 1) - y(k - 1)) / (2 * h);
    end

    disp("Point x = " + x(k) + " derivative = " + derivative_approx)
end
