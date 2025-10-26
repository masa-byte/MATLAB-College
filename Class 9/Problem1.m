close all; clear all; clc;

a = 0;
b = 1;
y0 = 1;
f = @(t, y) (t - y + 1);
f_true = @(t) (t + exp(-t));

N = [10 20 40 80 160];
tau_values = zeros(1, length(N));
error_values = zeros(1, length(N));

for i=1:length(N)
    n = N(i);
    tau_values(i) = (b - a) / n;

    [t_vals, y_vals] = forward_euler(f, a, b, y0, n);

    y_true = f_true(t_vals);

    error_values(i) = (sum(abs(y_vals - y_true))) / (length(y_true));
end

loglog(tau_values, error_values, 'b-o')
xlabel('Step tau = (b - a) / n')
ylabel('Error')
legend('Forward Euler Method')