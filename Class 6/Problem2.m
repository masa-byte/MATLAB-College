x = [-2 -1 0 1 2];
y = [2 1 1 1 2];
num_params = 3; % parabola curve

params = curve_fitting(x, y, num_params);

disp(params);

f = @(x) (params(1) + params(2) * x + params(3) * x.^2);

plot(x, y, 'bo', 'MarkerFaceColor','b')
hold on
plot(x, f(x))
hold off

title("Parabola Curve Fitting")
legend("Data points", "Fitted parabola curve")