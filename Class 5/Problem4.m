x = [1 2 3 4];
y = [-3 0 15 48];

coeffs = newton_polynomial(x, y);
disp(coeffs)

xx = 1.5;
result = 0;

for index=1:length(coeffs)
    sub_result = 1;

    for count=1:(index-1)
        sub_result = sub_result * (xx - x(count));
    end

    result = result + sub_result * coeffs(index);

end

disp(xx)
disp(result)
    