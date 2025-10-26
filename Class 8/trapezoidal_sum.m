function t_n = trapezoidal_sum(f, a, b, n)
    sum = 0;
    x = a;
    h = (b - a) / n;

    for k=0:n
        if k == 0 || k == n
            sum = sum + f(x);
        else
            sum = sum + 2 * f(x);
        end

        x = x + h;
    end

    t_n = (h / 2) * sum;
end