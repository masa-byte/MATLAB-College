close all; clear all; clc;

x = [0 21 38 54 71 88 100];
y = [1.7919 0.9783 0.6839 0.5194 0.4063 0.3318 0.2938];

num_params = 2; % linearized exponential curve

params_exp = curve_fitting(x, log(y), num_params);

disp(params_exp);

c1_exp = exp(params_exp(1));
c2_exp = params_exp(2);

disp([c1_exp, c2_exp])

f_exp = @(x) (c1_exp * exp(c2_exp * x));

rmse_exp = rmse(y, f_exp(x));
disp(rmse_exp)

plot(x, y, 'bo', 'MarkerFaceColor','b')
hold on
plot(x, f_exp(x))
hold off

title("Curve Fitting")
legend("Data points", "Least squares exponential curve; RMSE: " + rmse_exp)