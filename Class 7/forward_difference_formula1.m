function value = forward_difference_formula1(f, x0, h)
    value = (f(x0 + h) - f(x0)) / h;
end
