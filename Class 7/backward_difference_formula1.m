function value = backward_difference_formula1(f, x0, h)
    value = (f(x0) - f(x0 - h)) / h;
end
