function params = curve_fitting(x, y, num_params)
    % Solving the system A^T*A*x' = A^T * b

    % Forming matrix A as coefficients of corresponding equations
    % Matrix A is a Vandermonde matrix with number of rows being size(x),
    % and number of columns being num_params

    n = length(x);
    A = zeros(n, num_params);

    for k = 1:num_params
        A(:, k) = x.^(k-1); 
    end

    A_transpose = A';

    A_product = A_transpose * A;
    b_product = A_transpose * y';

    params = A_product \ b_product;
end