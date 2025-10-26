function odd_positive_count = find_odd_positive_count(A)
odd_positive_count = 0;

[n, m] = size(A);

for i = 1:n
    for j = 1:m
        if A(i,j) > 0 && mod(A(i,j), 2) == 1
            odd_positive_count = odd_positive_count + 1;
        end
    end
end
end

A = [1 2 3; 4 5 0; -1 -2 0];

find_odd_positive_count(A)

A = [0 5 0; 2 -3 -1];

find_odd_positive_count(A)