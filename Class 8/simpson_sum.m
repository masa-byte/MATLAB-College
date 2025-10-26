function s_n = simpson_sum(f, a, b, n)
    sum = 0;
    x = a;
    h = (b - a) / n;

    for k=0:n
        if k == 0 || k == n
            sum = sum + f(x);
        elseif mod(k, 2) == 1
            sum = sum + 4 * f(x);
        else 
            sum = sum + 2 * f(x);
        end

        x = x + h;
    end

    s_n = (h / 3) * sum;
end