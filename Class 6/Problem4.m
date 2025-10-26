% Solving the system A^T*A*x' = A^T * b

% Forming matrix A as coefficients of corresponding equations
% Matrix A is a special matrix with number of rows being size(x),
% and number of columns being num_params

x = [-3 -1.5 0 1.5 3];
y = [-0.1385 -2.1587 0.8330 2.2774 -0.5110];

n = length(x);
A = zeros(n, 2);

A(:, 1) = cos(x);
A(:, 2) = sin(x);

A_transpose = A';

A_product = A_transpose * A;
b_product = A_transpose * y';

params = A_product \ b_product;

disp(params);

f = @(x) (params(1) * cos(x) + params(2) * sin(x));

plot(x, y, 'bo', 'MarkerFaceColor','b')
hold on
plot(x, f(x))
hold off

title("Custom Curve Fitting")
legend("Data points", "Fitted custom curve")