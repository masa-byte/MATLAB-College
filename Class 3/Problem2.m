function P_n = taylor_polynomial(x, n)
    P_n = 1;

    for i = 1:n
        P_n = P_n + x.^i / factorial(i);
    end

end

x = linspace(-1.5, 1.5, 100);

P_1 = taylor_polynomial(x, 1);
P_2 = taylor_polynomial(x, 2);
P_3 = taylor_polynomial(x, 3);
P_4 = taylor_polynomial(x, 4);

y = exp(x);

plot(x, y, 'k-', 'LineWidth', 2)
hold on
plot(x, P_1, 'r--')
hold on
plot(x, P_2, 'g--')
hold on
plot(x, P_3, 'b--')
hold on
plot(x, P_4, 'm--', 'LineWidth', 2)
hold off
legend('f(x)=e^x', 'P_1(x)', 'P_2(x)', 'P_3(x)', 'P_4(x)')