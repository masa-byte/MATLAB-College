a = 0;
b = 3;

f = @(x) (x .* sqrt(1 + x.^2));

true_integral = integral(f, a, b);

N = [8 16 32 64 128];
h_values = zeros(1, length(N));
errors = zeros(1, length(N));

for i=1:length(N)
    n = N(i);
    h = (b - a) / n;

    h_values(i) = h;

    integral_approx = trapezoidal_sum(f, a, b, n);

    errors(i) = abs(true_integral - integral_approx);
end

loglog(h_values, errors, 'b-o')
title("Step sizes h vs. error in integral approximation")
xlabel("h-value")
ylabel("Absolute error")

legend("Trapezoidal sum")