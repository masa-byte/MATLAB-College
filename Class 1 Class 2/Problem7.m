R = 3;
L = 8;

h = linspace(0, 6, 100);

V = (R^2 * acos((R - h) / R) - (R - h) .* sqrt(2 * R * h - h.^2)) * L;

plot(h, V)
