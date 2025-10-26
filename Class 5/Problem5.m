f = @(x) (1 ./ (1 + 25 * x.^2));

x = linspace(-1, 1, 11);
x_transpose = x';

degree = length(x) - 1;

y = f(x);
y_transpose = y';

function V = make_vandermonde_matrix(x, degree)
    n = length(x);
    V = zeros(n, degree+1);

    for k = 0:degree
        V(:, degree+1-k) = x.^k; 
    end
end

vandermonde_matrix = make_vandermonde_matrix(x, degree);

a_n = vandermonde_matrix \ y_transpose;

xx = linspace(-1, 1, 200); 

yy_true = f(xx);

yy_poly = evaluate_polynomial(a_n, xx);

plot(xx, yy_true, 'r', 'LineWidth', 1) 
hold on
plot(xx, yy_poly, 'b--', 'LineWidth', 1.5)    % interpolation polynomial
plot(x, y, 'bo', 'MarkerFaceColor','b')      % interpolation nodes
hold off

legend('y=1 / (1 + 25*x^2)', append('y=P', int2str(degree),'(x)'), 'Interpolation points')