function value = second_derivative_central_difference_formula4(f, x0, h)
    value = (- f(x0 + 2 * h) + 16 * f(x0 + h) - 30 * f(x0) + 16 * f(x0 - h) - f(x0 - 2 * h)) / (12 * h^2);
end
