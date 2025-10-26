function value = forward_difference_formula2(f, x0, h)
    value = (- f(x0 + 2 * h) + 4 * f(x0 + h) -3 * f(x0)) / (2 * h);
end
