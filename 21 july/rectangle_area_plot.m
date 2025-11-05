
x = linspace(0, 2, 500);            % x from 0 to 2 (since x^2/4 ≤ 1 → x ≤ 2)
A = rectangle_area(x);              % Area at each x

plot(x, A, 'm-', 'LineWidth', 2);
xlabel('x-coordinate of corner');
ylabel('Area of Rectangle');
title('Area of Inscribed Rectangle vs. x');
grid on;
