x = 1.00001;

P_x = 1;

for i = 1:50
    P_x = P_x + x^i;
end

Q_x = (x^51 - 1) / (x - 1);

P_x - Q_x

