epsilon = 1e-9;
predicted_e = 0;
k = 0;

while abs(predicted_e - exp(1)) > epsilon
    predicted_e = predicted_e + (1 / factorial(k));
    k = k + 1;
end

n = k - 1;
disp(n)
