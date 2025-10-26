function value = central_difference_formula2(f, x0, h)
    value = (f(x0 + h) - f(x0 - h)) / (2 * h);
end
