function f_n = recursiveFunction(n)

if n == 1
    f_n = 1;
else
    f_n = 1 / (1 + recursiveFunction(n - 1));
end
end

recursiveFunction(10)
recursiveFunction(10^6)