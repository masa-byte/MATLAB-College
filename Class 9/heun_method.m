function [t_vals, y_vals] = heun_method(f, a, b, y_a, N)
    tau = (b - a) / N;
    t_vals = zeros(1, N);
    y_vals = zeros(length(y_a), N);

    t_vals(1) = a;
    
    y_vals(1) = y_a;

    for k=2:N
        t_vals(k) = t_vals(k - 1) + tau;

        f_tmp = f(t_vals(k - 1), y_vals(k - 1));
        y_tmp = y_vals(k - 1) + tau * f_tmp;
        y_vals(k) = y_vals(k - 1) + (tau / 2) * (f_tmp + f(t_vals(k), y_tmp));
    end

end