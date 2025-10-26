function [root, num_iterations] = secant(f, p0, p1, tol)
    p_prevprev = p0;
    p_prev = p1;

    root = p0;
    num_iterations = 0;

    while 1
        f_p_prevprev = f(p_prevprev);
        f_p_prev = f(p_prev);

        prev_root = root;
        root = p_prev - (f_p_prev * (p_prev - p_prevprev)) / (f_p_prev - f_p_prevprev);

        num_iterations = num_iterations + 1;

        p_prevprev = p_prev;
        p_prev = root;

        if abs(root - prev_root) < tol
            break
        end

        if num_iterations > 10^4
            num_iterations = 0;
            break    
        end
    end
end