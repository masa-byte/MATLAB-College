x = [0 21 38 54 71 88 100];
y = [1.7919 0.9783 0.6839 0.5194 0.4063 0.3318 0.2938];

coeffs = newton_polynomial(x, y);
disp(coeffs)

function result = f(coeffs, x, x_test)
    result = 0;

    for index=length(coeffs):-1:2
        result = result + coeffs(index);
        result = result .* (x_test - x(index - 1));
    end

    result = result + coeffs(1);
end

test_values = [10 30 60];
true_values = [1.3081 0.8005 0.4736];

for k=1:length(test_values)
    x_test = test_values(k);
    
    result = f(coeffs, x, x_test);
    
    error = abs(true_values(k) - result);
    disp("Temp:" + x_test + " Result: " + result + " Error: " + error)
end

range = linspace(0, 100, 1000);
results = f(coeffs, x, range);

plot(x, y, 'bo', 'MarkerFaceColor', 'blue')
hold on
plot(range, results)
hold off

title("Newton's Polynomial Interpolation")
legend("Data points", "Newton's polynomial")
