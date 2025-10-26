f = @(x) (sin(x));

x = [0 pi/6 pi/4 pi/3 pi/2];
x_transpose = x';

y = [0 1/2 sqrt(2)/2 sqrt(3)/2 1];
y_transpose = y';

x_test = (2*pi)/9;

vandermonde_matrix = [x_transpose.^4 x_transpose.^3 x_transpose.^2 x_transpose.^1 x_transpose.^0];

a_n = vandermonde_matrix \ y_transpose;

y_test = f(x_test);
y_approx = evaluate_polynomial(a_n, x_test);

disp("Computed value is " + y_test)
disp("Approximated value is " + y_approx)
disp("Absolute error with true value is " + abs(y_test - y_approx))

xx = linspace(0, pi/2, 200); 

yy_true = f(xx);

yy_poly = evaluate_polynomial(a_n, xx);

plot(xx, yy_true, 'r', 'LineWidth', 1)   % sin(x)
hold on
plot(xx, yy_poly, 'b--', 'LineWidth', 1.5)    % interpolation polynomial
plot(x, y, 'bo', 'MarkerFaceColor','b')      % interpolation nodes
hold off

legend('y=sin(x)', 'y=P4(x)', 'Interpolation points')