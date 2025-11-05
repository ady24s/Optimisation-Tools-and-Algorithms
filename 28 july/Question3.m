x = linspace(-10, 30);
y = linspace(0, 0);
plot(x, y)
hold on;
plot(y, x)
grid on;

xlabel('X-axis');
ylabel('Y-axis');
title('Graphical Method - Maximize Z = 4x + 5y');

% Step 2: Plot constraint lines
x1 = linspace(0, 20, 100);
y1 = 20 - x1;            % From x + y = 20
plot(x1, y1, 'r', 'LineWidth', 2); 

x2 = linspace(0, 24, 100);
y2 = (72 - 3*x2)/4;      % From 3x + 4y = 72
plot(x2, y2, 'g', 'LineWidth', 2);

% Step 3: Plot vertices (feasible region corners)
scatter(0, 20, 'MarkerFaceColor', 'blue');   
text(0, 20, '  A(0, 20)', 'FontSize', 9);

scatter(20, 0, 'MarkerFaceColor', 'red');     
text(20, 0, '  B(20, 0)', 'FontSize', 9);

scatter(0, 0, 'MarkerFaceColor', 'yellow');
text(0, 0, '  O(0, 0)', 'FontSize', 9);

scatter(8, 12, 'MarkerFaceColor', 'green');
text(8, 12, '  C(8, 12)', 'FontSize', 9);

% Step 4: Calculate Z at each vertex
Z_A = 4*0 + 5*20;        % = 100
Z_B = 4*20 + 5*0;        % = 80
Z_C = 4*8 + 5*12;        % = 32 + 60 = 92
Z_O = 0;

disp('Z values at each point:');
fprintf('Z at (0, 20)       = %.2f\n', Z_A);
fprintf('Z at (20, 0)       = %.2f\n', Z_B);
fprintf('Z at (8, 12)       = %.2f\n', Z_C);
fprintf('Z at (0, 0)        = %.2f\n', Z_O);

disp(' ');
disp(' Maximum Z = 100 at point (0, 20)');
