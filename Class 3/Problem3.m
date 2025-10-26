function P = polynomial(x)
    P = -1 +  2 * x +  4 * x.^2 - 5 * x.^3 + 3 * x.^4;
end

function Q = nested_polynomial(x)
    Q = -1 + x .* (2 + x .* (4 + x .* (-5 + 3 * x)));
end

x = linspace(-1, 1, 1e6);

tic;
polynomial(x);
elapsed_p = toc;

tic;
nested_polynomial(x);
elapsed_q = toc;

difference = elapsed_p - elapsed_q;

disp(['Elapsed time for P: ', num2str(elapsed_p), ' seconds']);
disp(['Elapsed time for Q: ', num2str(elapsed_q), ' seconds']);
disp(['Difference: ', num2str(difference), ' seconds']); % nested form has less operations, thus it is faster to execute
