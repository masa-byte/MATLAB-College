function coeffs = newton_polynomial(x, y)
    f_prev = zeros(1, length(x));
    coeffs = zeros(1, length(x));

    for i=1:length(x)
        f_prev(i) = y(i);
    end

    coeffs(1) = f_prev(1);

    for level=2:length(x)
        f = zeros(1, length(x) + 1 - level);
        index = 1;

        for k=2:length(f_prev)
            f(index) = (f_prev(k) - f_prev(k - 1)) / (x(k + level - 2) - x(k - 1));
            index = index + 1;
        end

        coeffs(level) = f(1);

        f_prev = f;
    end
end