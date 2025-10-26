function m_n = midpoint_sum(f, a, b, n)
    sum = 0;
    x = a;
    h = (b - a) / n;

    for k=0:n
        sum = sum + f(x);

        x = x + h;
    end

    m_n = h * sum;
end