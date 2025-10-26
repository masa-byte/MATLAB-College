function prod = product_of_non_zero_entries(v)
prod = 1;
for i = 1:length(v)
    if v(i) ~= 0
        prod = prod * v(i);
    end
end
end

v = [1 2 3 4 5 0 0];

product_of_non_zero_entries(v)

v = [0 5 0];

product_of_non_zero_entries(v)