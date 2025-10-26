p0 = 0;

root = fsolve(@f, p0);

exact_root = 2 - sqrt(2);

disp(abs(root - exact_root))