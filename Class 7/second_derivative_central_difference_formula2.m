function value = second_derivative_central_difference_formula2(f, x0, h)
    value = (f(x0 + h) - 2 * f(x0) + f(x0 - h)) / h^2;
end
