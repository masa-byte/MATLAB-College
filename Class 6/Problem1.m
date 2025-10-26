x = [4 5 6 7 8];
y = [2 2.23607 2.44949 2.64575 2.82843];
num_params = 2; % linear curve

params = curve_fitting(x, y, num_params);

disp(params);

f = @(x) (params(1) + params(2) * x);

plot(x, y, 'bo', 'MarkerFaceColor','b')
hold on
plot(x, f(x))
hold off

title("Linear Curve Fitting")
legend("Data points", "Fitted linear curve")