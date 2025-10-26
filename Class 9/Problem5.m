close all; clear all; clc;

a = 0;
b = 40;
y0 = [2 3];
f = {
    @(t, x, y) (1.2 * x - 0.6 * x * y);
    @(t, x, y) (0.3 * x * y - 0.8 * y);
    };

tau = 0.01;
N = (b - a) / tau;

% Forward Euler
[t_vals, y_vals] = forward_euler_system(f, a, b, y0, N);

subplot(1, 2, 1);
plot(t_vals, y_vals(1, :), 'b-')
hold on
plot(t_vals, y_vals(2, :), 'r-')
hold off

xlabel('t values')
ylabel('y values')
legend('prey', 'predator')
title("Forward Euler Method for Predator-Prey Problem")

% Ode45 solver
tspan = [0 40];
f_combined = @(t, y) [
    1.2 * y(1) - 0.6 * y(1) * y(2);
    0.3 * y(1) * y(2) - 0.8 * y(2)
];

[t_vals, y_vals] = ode45(f_combined, tspan, y0);

subplot(1, 2, 2);
plot(t_vals, y_vals(:, 1), 'b-')
hold on
plot(t_vals, y_vals(:, 2), 'r-')
hold off

xlabel('t values')
ylabel('y values')
legend('prey', 'predator')
title("Ode45 Solver for Predator-Prey Problem")

