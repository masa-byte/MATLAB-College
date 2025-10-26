function squareEquation(a, b, c)
    delta = b^2 - 4*a*c;
    
    if delta < 0
        fprintf("Equation %dx^2 + %dx + %d has no real roots.\n", a, b, c);
    elseif delta == 0
        x = (-b) / (2 * a);
        fprintf("Equation %dx^2 + %dx + %d has one real root: x = %.3f\n", a, b, c, x);
    else
        x1 = ((-b) + sqrt(delta)) / (2 * a);
        x2 = ((-b) - sqrt(delta)) / (2 * a);
        fprintf("Equation %dx^2 + %dx + %d has two real roots: x1 = %.3f and x2 = %.3f\n", a, b, c, x1, x2);
    end
end

squareEquation(1,1,-6)
squareEquation(1,-6,9)
squareEquation(1,1,6)


