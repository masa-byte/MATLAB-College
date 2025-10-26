function avg = average_of_positive_entries(A)
sum = 0;
count = 0;

[n, m] = size(A);

for i = 1:n
    for j = 1:m
        if A(i,j) > 0
            sum = sum + A(i,j);
            count = count + 1;
        end
    end
end

avg = sum / count;
end

A = [1 2 3; 4 5 0; -1 -2 0];

average_of_positive_entries(A)

A = [0 5 0];

average_of_positive_entries(A)