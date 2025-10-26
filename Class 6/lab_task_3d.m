close all; clear all; clc;

x = [0 21 38 54 71 88 100];
y = [1.7919 0.9783 0.6839 0.5194 0.4063 0.3318 0.2938];

num_params = 2; % linear/linearized curve

params_lin = curve_fitting(x, y, num_params);

f_lin = @(x) (params_lin(1) + params_lin(2) * x);

rmse_lin = rmse(f_lin(x), y);

params_exp = curve_fitting(x, log(y), num_params);
c1_exp = exp(params_exp(1));
c2_exp = params_exp(2);

f_exp = @(x) (c1_exp * exp(c2_exp * x));

rmse_exp = rmse(y, f_exp(x));

plot(x, y, 'bo', 'MarkerFaceColor','b')
hold on
plot(x, f_exp(x))
hold on
plot(x, f_lin(x))
hold off

title("Curve Fitting")
legend("Data points", "Least squares exponential curve; RMSE: " + rmse_exp, "Least squares line; RMSE: " + rmse_lin)