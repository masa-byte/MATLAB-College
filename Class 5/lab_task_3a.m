x = [0 21 38 54 71 88 100];
y = [1.7919 0.9783 0.6839 0.5194 0.4063 0.3318 0.2938];

coeffs = newton_polynomial(x, y);
disp(coeffs)

function result = f(coeffs, x, xx)
    result = 0;

    for index=1:length(coeffs)
        sub_result = 1;
    
        for count=1:(index-1)
            sub_result = sub_result .* (xx - x(count));
        end
    
        result = result + sub_result .* coeffs(index);
    
    end
end

test_values = [10 30 60];
true_values = [1.3081 0.8005 0.4736];

for k=1:length(test_values)
    xx = test_values(k);
    
    result = f(coeffs, x, xx);
    
    error = abs(true_values(k) - result);
    disp("Temp:" + xx + " Result: " + result + " Error: " + error)
end

range = linspace(0, 100, 1000);
results = f(coeffs, x, range);

plot(x, y, 'bo', 'MarkerFaceColor', 'blue')
hold on
plot(range, results)
hold off

title("Newton's Polynomial Interpolation")
legend("Data points", "Newton's polynomial")
