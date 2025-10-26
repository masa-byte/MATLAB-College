function a_n = sequence(n)
a_1 = 2;

a_prev = a_1;
for k = 2:n
    a_next = sqrt(1 + a_prev);
    a_prev = a_next;
end

a_n = a_next;
end

known_limit = (1 + sqrt(5)) / 2

a_3 = sequence(3)
a_10 = sequence(10)
a_20 = sequence(20)
a_1000 = sequence(1000)


if a_3 == known_limit
    disp('Value matches the known limit')
end

if a_10 == known_limit
    disp('Value matches the known limit')
end

if a_20 == known_limit
    disp('Value matches the known limit')
end

if a_1000 == known_limit
    disp('Value matches the known limit')
end