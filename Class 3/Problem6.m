function y = f(t)
    y = 1 ./ (1 + exp(-t));
end

function y = g(t)
    y = 1 ./ (1 + exp(-2 * t));
end

function y = v(t)
    y = 1 ./ (1 + exp(-4 * t));
end

function plot_function(x, fn, name, index)
    subplot(3, 1, index)
    plot(x, fn)
    title(name)
    xlabel('Time')
    ylabel('Energy')
end

x = linspace(-4, 4, 100);

y_f = f(x);
y_g = g(x);
y_v = v(x);

plot_function(x, y_f, 'f(x)', 1)
plot_function(x, y_g, 'g(x)', 2)
plot_function(x, y_v, 'v(x)', 3)