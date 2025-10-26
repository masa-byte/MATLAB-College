a = 0;
b = 3;

f = @(x) (x .* sqrt(1 + x.^2));

true_integral = integral(f, a, b);

N = [8 16 32 64 128];
h_values = zeros(1, length(N));
errors = zeros(3, length(N));

for i=1:length(N)
    n = N(i);
    h = (b - a) / n;

    h_values(i) = h;

    integral_approx1 = trapezoidal_sum(f, a, b, n);
    integral_approx2 = simpson_sum(f, a, b, n);
    integral_approx3 = midpoint_sum(f, a, b, n);

    errors(1, i) = abs(true_integral - integral_approx1);
    errors(2, i) = abs(true_integral - integral_approx2);
    errors(3, i) = abs(true_integral - integral_approx3);
end

loglog(h_values, errors(1, :), 'b-o')
hold on
loglog(h_values, errors(2, :), 'g-o')
loglog(h_values, errors(3, :), 'r-o')

title("Step sizes h vs. error in integral approximation")
xlabel("h-value")
ylabel("Absolute error")

legend("Trapezoidal sum", "Simpson's sum", "Midpoint sum")