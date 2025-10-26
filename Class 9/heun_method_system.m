function [t_vals, y_vals] = heun_method_system(f, a, b, y_a, N)
    % f: cell array of function handles {f1, f2, ..., fn}
    % a, b: time interval
    % y_a: vector of initial values [y1_0, y2_0, ..., yn_0]
    % N: number of steps

    m = length(y_a); % number of equations

    tau = (b - a) / N;
    t_vals = zeros(1, N);
    y_vals = zeros(m, N);

    t_vals(1) = a;
    y_vals(:, 1) = y_a(:);

    for k=2:N
        t_vals(k) = t_vals(k - 1) + tau;

        for i=1:m
            fun = f{i};

            f_tmp = fun(t_vals(k - 1), y_vals(1, k - 1), y_vals(2, k - 1), y_vals(3, k - 1));

            y_tmp1 = y_vals(1, k - 1) + tau * f_tmp;
            y_tmp2 = y_vals(2, k - 1) + tau * f_tmp;
            y_tmp3 = y_vals(3, k - 1) + tau * f_tmp;

            y_vals(i, k) = y_vals(i, k - 1) + (tau / 2) * (f_tmp + fun(t_vals(k), y_tmp1, y_tmp2, y_tmp3));
        end
    end

end