f = @(x) (x * exp(-2 * x));
Df = @(x) exp(-2 * x) * (1 - 2 * x);

x0_ = [1 2];
samples = 10;

figure;

for i=1:length(x0_)
    x0 = x0_(i);

    h = zeros(1, samples);
    derivative_values = zeros(3, samples);
    absolute_errors = zeros(3, samples);

    true_derivative = Df(x0);

    for k=1:samples
        h(k) = 2^(-k);
    
        derivative_values(1, k) = forward_difference_formula1(f, x0, h(k));
        absolute_errors(1, k) = abs(derivative_values(1, k) - true_derivative);

        derivative_values(2, k) = central_difference_formula2(f, x0, h(k));
        absolute_errors(2, k) = abs(derivative_values(2, k) - true_derivative);

        derivative_values(3, k) = central_difference_formula4(f, x0, h(k));
        absolute_errors(3, k) = abs(derivative_values(3, k) - true_derivative);
    end


    subplot(1, 2, i); % 1 row, 2 columns, current plot index = i

    loglog(h, absolute_errors(1, :), 'b-o', 'LineWidth', 1.2)
    hold on
    loglog(h, absolute_errors(2, :), 'g-o', 'LineWidth', 1.2)
    loglog(h, absolute_errors(3, :), 'r-o', 'LineWidth', 1.2)
    hold off
    
    xlabel("Step size h")
    ylabel("Absolute error")
    legend("Forward (O(h))", "Central (O(h^2))", "Central (O(h^4))")
    title("Error vs h for x₀ = " + num2str(x0))
end


