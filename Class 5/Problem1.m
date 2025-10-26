p = [1 1 0 -1];
x = linspace(0, 1, 100);

y = evaluate_polynomial(p, x);

plot(x, y)
xlabel('X values')
ylabel('Y (Polynomial) values')