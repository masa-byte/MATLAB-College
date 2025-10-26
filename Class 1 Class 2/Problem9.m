x = linspace(-4, 4, 32);

f = (1 / 2) * (1 + (x ./ sqrt(1 + x.^2)));

g = 1 ./ (1 + exp(-x));

v = 1 ./ (1 + exp(-2*x));

plot(x, f, 'k-s')
hold on
plot(x, g, 'm--d')
hold on
plot(x, v, 'b:+')
hold off

title('Approximations of Heaviside step function')
legend('f(x)', 'g(x)', 'v(x)')