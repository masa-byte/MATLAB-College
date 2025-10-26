f = @(x) (x * exp(-2 * x));
Df = @(x) exp(-2 * x) * (1 - 2 * x);

x0 = 1;
samples = 10;

h = zeros(1, samples);
derivative_values = zeros(2, samples);
absolute_errors = zeros(2, samples);

true_derivative = Df(x0);

for k=1:samples
    h(k) = 2^(-k);

    derivative_values(1, k) = second_derivative_central_difference_formula2(f, x0, h(k));
    absolute_errors(1, k) = abs(derivative_values(1, k) - true_derivative);

    derivative_values(2, k) = second_derivative_central_difference_formula4(f, x0, h(k));
    absolute_errors(2, k) = abs(derivative_values(2, k) - true_derivative);
end

loglog(h, absolute_errors(1, :), 'b-o', 'LineWidth', 1.2)
hold on
loglog(h, absolute_errors(2, :), 'g-o', 'LineWidth', 1.2)
hold off

xlabel("Step size h")
ylabel("Absolute error")
legend("Second Derivatove Central (O(h^2))", "Second Derivative Central (O(h^4))")
title("Error vs h for x₀ = " + num2str(x0))


