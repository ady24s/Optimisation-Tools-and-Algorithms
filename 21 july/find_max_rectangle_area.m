% Script to find max area of rectangle inscribed in ellipse

x = linspace(0, 2, 500);       
A = rectangle_area(x);        

% Find maximum area and corresponding x
[max_area, idx] = max(A);
x_opt = x(idx);
y_opt = sqrt(1 - (x_opt^2)/4);


fprintf('Maximum area = %.4f\n', max_area);
fprintf('Optimal rectangle dimensions:\n');
fprintf('  Width  = %.4f\n', 2 * x_opt);
fprintf('  Height = %.4f\n', 2 * y_opt);

% Optional plot
plot(x, A, 'm-', 'LineWidth', 2);
xlabel('x (corner position)');
ylabel('Area of Rectangle');
title('Max Area of Rectangle Inscribed in Ellipse');
grid on;
