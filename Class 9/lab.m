close all; clear all; clc;

a = 0;
b = 200;

y0 = [997 3 0 0];
N = sum(y0);

alpha = 0.03;
beta = 0.4;
gamma = 0.005;

f = {
    @(t, s, i, r, v, alpha, beta, gamma, N) ((- beta / N) * i * s - gamma * s);
    @(t, s, i, r, v, alpha, beta, gamma, N) ((beta / N) * i * s - alpha * i);
    @(t, s, i, r, v, alpha, beta, gamma, N) (alpha * i);
    @(t, s, i, r, v, alpha, beta, gamma, N) (gamma * s);
    };

tau = 20;
n = (b - a) / tau;

m = length(y0); % number of equations

t_vals = zeros(1, n);
y_vals = zeros(m, n);

t_vals(1) = a;
y_vals(:, 1) = y0(:);

for k=2:n
    t_vals(k) = t_vals(k - 1) + tau;

    for i=1:m
        fun = f{i};
        f_tmp = fun(t_vals(k - 1), y_vals(1, k - 1), y_vals(2, k - 1), y_vals(3, k - 1), y_vals(4, k - 1), alpha, beta, gamma, N);

        y_vals(i, k) = y_vals(i, k - 1) + tau * f_tmp;
    end
end

[Imax, idx] = max(y_vals(2, :));
t_peak = t_vals(idx);
disp(t_peak + " " + Imax)

subplot(1,2,1)
plot(t_vals, y_vals(1, :), 'b--')
hold on
plot(t_vals, y_vals(2, :), 'r--')
plot(t_vals, y_vals(3, :), 'g-')
plot(t_vals, y_vals(4, :), 'm--')
hold off

xlabel('t values')
ylabel('y values')
legend('S(t)', 'I(t)', 'R(t)', 'V(t)')
title("Forward Euler Method")



% Ode45 solver
tspan = [0 200];

f_combined = @(t, y, alpha, beta, gamma, N) [
    (-beta / N) * y(2) * y(1) - gamma * y(1);
    (beta / N) * y(2) * y(1) - alpha * y(2)
    alpha * y(2);
    gamma * y(1);
];

[t_vals, y_vals] = ode45(@(t, y) f_combined(t, y, alpha, beta, gamma, N), tspan, y0);

[Imax, idx] = max(y_vals(:, 2));
t_peak = t_vals(idx);
disp(t_peak + " " + Imax)

subplot(1,2,2)
plot(t_vals, y_vals(:, 1), 'b-')
hold on
plot(t_vals, y_vals(:, 2), 'r-')
plot(t_vals, y_vals(:, 3), 'g-')
plot(t_vals, y_vals(:, 4), 'm-')
hold off

xlabel('t values')
ylabel('y values')
legend('S(t)', 'I(t)', 'R(t)', 'V(t)')
title("Ode45 Solver")

