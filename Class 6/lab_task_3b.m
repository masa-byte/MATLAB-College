close all; clear all; clc;

x = [0 21 38 54 71 88 100];
y = [1.7919 0.9783 0.6839 0.5194 0.4063 0.3318 0.2938];

num_params = 2; % line

params = curve_fitting(x, y, num_params);

disp(params);

f = @(x) (params(1) + params(2) * x);

error = rmse(f(x), y);
disp(error)

plot(x, y, 'bo', 'MarkerFaceColor','b')
hold on
plot(x, f(x))
hold off

title("Curve Fitting")
legend("Data points", "Least squares line; RMSE: " + error)