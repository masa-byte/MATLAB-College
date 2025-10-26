function [t_vals, y_vals] = forward_euler(f, a, b, y_a, N)
    tau = (b - a) / N;
    t_vals = zeros(1, N);
    y_vals = zeros(1, N);

    t_vals(1) = a;
    y_vals(1) = y_a;

    for k=2:N
        t_vals(k) = t_vals(k - 1) + tau;
        y_vals(k) = y_vals(k - 1) + tau * f(t_vals(k - 1), y_vals(k - 1));
    end

end