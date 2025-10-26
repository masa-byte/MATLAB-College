function [root, num_iterations] = modified_newton(g, g_der, p0, tol, m)
    p_n = p0;
    num_iterations = 0;
    while 1
        precision = g(p_n)/(g_der(p_n) + 1e-21); % Adding a very small constant to prevent division by 0
        root = p_n - m * precision;
        num_iterations = num_iterations + 1;

        if abs(precision) < tol
            break
        end

        if num_iterations > 10^4
            num_iterations = 0;
            break    
        end

        p_n = root;
    end
end
        