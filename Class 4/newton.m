function [root, num_iterations] = newton(g, g_der, p0, tol)
    p_n = p0;
    num_iterations = 0;
    while 1
        precision = g(p_n)/g_der(p_n);
        root = p_n - precision;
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
        