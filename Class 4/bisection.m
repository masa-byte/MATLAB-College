function [root, num_iterations] = bisection(f, a, b, tol)
    num_iterations = 0;

    a_n = a;
    b_n = b;

    while 1
        root = (a_n + b_n) / 2;
        num_iterations = num_iterations + 1;

        if (b_n - a_n) / 2 < tol
            break
        end

        fa_n = f(a_n);
        fb_n = f(b_n);
        f_root = f(root);
    
        if sign(f_root) ~= sign(fa_n)
            b_n = root;
        else
            a_n = root;
        end

        if (f_root == 0)
            break;
        end
    end
end