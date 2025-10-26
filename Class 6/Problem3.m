x = [1 2 3 4 5];
y = [0.6 1.9 4.3 7.6 12.6];
num_params = 2; % linearized exponential/power curve

params_exp = curve_fitting(x, log(y), num_params);

disp(params_exp);

c1_exp = exp(params_exp(1));
c2_exp = params_exp(2);

disp([c1_exp, c2_exp])

f_exp = @(x) (c1_exp * exp(c2_exp * x));

rmse_exp = rmse(f_exp(x), y);

params_power = curve_fitting(log(x), log(y), num_params);

disp(params_power);

c1_power = exp(params_power(1));
c2_power = params_power(2);

disp([c1_power, c2_power])

f_power = @(x) (c1_power * x.^c2_power);

rmse_power = rmse(y, f_power(x));

plot(x, y, 'bo', 'MarkerFaceColor','b')
hold on
plot(x, f_exp(x))
hold on
plot(x, f_power(x))
hold off

title("Linearized Curves Fitting")
legend("Data points", "Fitted exponential curve; RMSE: " + rmse_exp, "Fitted power curve; RMSE: " + rmse_power)