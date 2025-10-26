function [root, num_iterations] = fixedpoint(g, p0, tol)
    p_n = p0;
    num_iterations = 0;
    while 1
        root = g(p_n);
        num_iterations = num_iterations + 1;

        if abs(root - p_n) < tol
            break
        end

        if num_iterations > 10^4
            num_iterations = 0;
            break    
        end

        p_n = root;
    end
end
        