close all; clear all; clc;

a = 0;
b = 1;
y0 = 1;
f = @(t, y) (- 50 * y);
f_true = @(t) (exp(-50 * t));

tau_values = [0.01, 0.05, 0.04];
error_values = zeros(1, length(tau_values));

for i=1:length(tau_values)
    tau = tau_values(i);
    n = (b - a) / tau;

    [t_vals, y_vals] = forward_euler(f, a, b, y0, n);

    y_true = f_true(t_vals);

    error_values(i) = (sum(abs(y_vals - y_true))) / (length(y_true));

    figure;
    plot(t_vals, y_true, 'b-', 'LineWidth', 2);
    hold on;
    plot(t_vals, y_vals, 'r--', 'LineWidth', 2.5);
    legend('Exact', 'Forward Euler');
    xlabel('t');
    ylabel('y(t)');
    title(['Forward Euler: \tau = ', num2str(tau), ', Error = ', num2str(error_values(i))]);
end

