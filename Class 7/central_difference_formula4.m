function value = central_difference_formula4(f, x0, h)
    value = (8 * f(x0 + h) - 8 * f(x0 - h) + f(x0 - 2 * h) - f(x0 + 2 * h)) / (12 * h);
end
