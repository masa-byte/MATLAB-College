function findPrimes(n)
for i = n:2*n
    if isprime(i)
        disp(i)
    end
end
end

findPrimes(10)

findPrimes(10^6)