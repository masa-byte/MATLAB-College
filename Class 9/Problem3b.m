close all; clear all; clc;

a = 0;
b = 1;
y0 = 1;
f = @(t, y) (- 50 * y);
f_true = @(t) (exp(-50 * t));

tau = 0.05;
n = (b - a) / tau;

t_vals = zeros(1, n);
y_vals = zeros(1, n);

t_vals(1) = a;
y_vals(1) = y0;

for k=2:n
    t_vals(k) = t_vals(k - 1) + tau;
    y_vals(k) = y_vals(k - 1) / (1 + 50 * tau);
end

y_true = f_true(t_vals);

error = (sum(abs(y_vals - y_true))) / (length(y_true));

figure;
plot(t_vals, y_true, 'b-', 'LineWidth', 2);
hold on;
plot(t_vals, y_vals, 'r--', 'LineWidth', 2.5);
legend('Exact', 'Backward Euler');
xlabel('t');
ylabel('y(t)');
title(['Backward Euler: \tau = ', num2str(tau), ', Error = ', num2str(error)]);