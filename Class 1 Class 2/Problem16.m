function matrix = generate_matrix_from_n(n)
matrix = zeros(n)
for i = 1:n
    for j = 1:n
        if i == 1 || j == 1
            matrix(i,j) = 1;
        else
            matrix(i,j) = matrix(i-1,j) + matrix(i, j-1);
        end
    end
end
end

generate_matrix_from_n(5)

