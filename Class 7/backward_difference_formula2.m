function value = backward_difference_formula2(f, x0, h)
    value = (3 * f(x0) - 4 * f(x0 - h) + f(x0 - 2 * h)) / (2 * h);
end
