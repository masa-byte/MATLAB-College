close all; clear all; clc;

x = [0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1];
y = [1.5 1.21 0.96 0.75 0.58 0.45 0.36 0.31 0.3 0.33 0.4];
x_mid = 0.05:0.1:0.95;

h = x_mid(1) - x(1);

for k = 1:length(x) - 1
    derivative_approx = (y(k + 1) - y(k)) / (2 * h);
    interpolated_y = y(k) + ((x_mid(k) - x(k)) / (x(k + 1) - x(k))) * (y(k + 1) - y(k));

    disp("Point x = " + x_mid(k) + " derivative = " + derivative_approx)
    disp("Point x = " + x_mid(k) + " interpolated value = " + interpolated_y)
end

