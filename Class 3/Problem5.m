function squareEquation(a, b, c)
    delta = b^2 - 4*a*c;
    
    if delta < 0
        fprintf("Equation %dx^2 + %dx + %d has no real roots.\n", a, b, c);
    elseif delta == 0
        x = (-b) / (2 * a);
        fprintf("Equation %dx^2 + %dx + %d has one real root: x = %.3f\n", a, b, c, x);
    else
        if b > 0
            x1 = -(2 * c) / (b + sqrt(delta));
            x2 = (-b - sqrt(delta)) / (2 * a);
        else
            x1 = (-b + sqrt(delta)) / (2 * a);
            x2 = -(2 * c) / (b - sqrt(delta));
        end
            disp(x1)
            disp(x2)
    end
end

squareEquation(1,-1e12, 1)
squareEquation(1,1e12, 1)


