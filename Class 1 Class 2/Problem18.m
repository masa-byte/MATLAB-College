function digit_sum = find_digit_sum(n)
temp = n;
digit_sum = 0;

while temp ~= 0
    digit = mod(temp, 10);
    digit_sum = digit_sum + digit;
    temp = idivide(temp, int16(10));
end

end

find_digit_sum(123)

find_digit_sum(52)

find_digit_sum(2001)