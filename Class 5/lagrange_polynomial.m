function result = lagrange_polynomial(x, y, xx)
    result = 0;
    
    for k=1:length(x)
        L = 1;
    
        for j=1:length(x)
            if (k == j)
                continue
            end

            L = L * ((xx - x(j)) / (x(k) - x(j)));
        end

        result = result + L * y(k);
    end
end