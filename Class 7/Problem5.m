f = @(x) (x * log(x));
Df = @(x) (log(x) + 1);

x0 = 1;
samples = 10;
h = zeros(1, samples);
derivative_values = zeros(1, samples);
absolute_errors = zeros(1, samples);

true_derivative = Df(x0);

for k=1:samples
    h(k) = 2^(-k);

    derivative_values(k) = forward_difference_formula2(f, x0, h(k));
    absolute_errors(k) = abs(derivative_values(k) - true_derivative);
end


loglog(h, absolute_errors, 'b-o')

xlabel("h values")
ylabel("absolute error")
legend("Forward difference formula (1)")
title("Absolute errors for approximating f'(x) for f(x) = sin(x)")


