close all; clear all; clc;

a = 0;
b = 10;
y0 = [30 1 30];
f = {
    @(t, x, y, z) (y - x * y + x - x ^ 2);
    @(t, x, y, z) (- y - x * y + z);
    @(t, x, y, z) (0.161 * (x - y));
    };

tau = 0.01;
N = (b - a) / tau;

[t_vals, y_vals] = heun_method_system(f, a, b, y0, N);

plot(t_vals, y_vals(1, :), 'b-')
hold on
plot(t_vals, y_vals(2, :), 'r-')
plot(t_vals, y_vals(3, :), 'g-')
hold off

xlabel('t values')
ylabel('y values')
legend('x(t)', 'y(t)', 'z(t)')