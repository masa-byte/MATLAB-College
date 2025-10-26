function y = approximate_sin(x)
    y = x - x.^3 / 6 + x.^5 / 120;
end


x = linspace(-0.3, 0.3, 1e6);

approximated_sin = approximate_sin(x);
true_sin = sin(x);

error = abs(approximated_sin - true_sin);

disp(max(error))