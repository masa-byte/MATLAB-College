x = linspace(-1,4,1000);

y1 = f(x);
y2 = 0;

plot(x, y1)
hold on
yline(y2)
hold off

xlabel("x")
ylabel("y")
title("Graph of Function f")
legend("y=0", "y=f(x)")
