function [t_vals, y_vals] = rk3(f, a, b, y_a, N)
    tau = (b - a) / N;
    t_vals = zeros(1, N + 1);
    y_vals = zeros(1, N + 1);

    t_vals(1) = a;
    y_vals(1) = y_a;

    for k=2:N
        k1 = f(t_vals(k - 1), y_vals(k - 1));
        k2 = f(t_vals(k - 1) + 0.5 * tau, y_vals(k - 1) + tau * 0.5 * k1);
        k3 = f(t_vals(k - 1) + 1 * tau, y_vals(k - 1) + tau * ((-1) * k1 + 2 * k2));

        t_vals(k) = t_vals(k - 1) + tau;
        y_vals(k) = y_vals(k - 1) + tau * ((1/6) * k1 + (2/3) * k2 + (1/6) * k3);
    end

end