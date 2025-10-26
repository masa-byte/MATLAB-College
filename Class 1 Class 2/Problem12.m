function f_n = fibonacci(n)
    % Computes the nth Fibonacci number
    if n == 1
        f_n = 0;
    elseif n == 2
        f_n = 1;
    else
        f1 = 0;
        f2 = 1;
        for k = 3:n
            fn = f1 + f2;
            f1 = f2;
            f2 = fn;
        end
        f_n = fn;
    end
end

n = 1:30;
ratios = zeros(size(n));

for i = 1:length(n)
    ratio = fibonacci(n(i))/fibonacci(n(i) + 1);
    ratios(i) = ratio;
end

golden = (sqrt(5)-1)/2;

plot(n, ratios, 'k--o')
hold on
yline(golden, 'r--', 'LineWidth', 2)
hold off

xlabel('N')
ylabel('f_n / f_{n+1}')
title('Fibonacci ratio approaching the Golden Ratio')
legend('f_n / f_{n+1}', 'Golden Ratio')
grid on