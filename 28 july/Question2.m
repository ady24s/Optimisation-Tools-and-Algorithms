x = linspace(-350, 350);
y = linspace(0, 0);
plot(x, y)  
hold on;
plot(y, x)  
grid on;

xlabel('X-axis');
ylabel('Y-axis');
title('Graphical Method - Maximize Z = 50x + 60y');

% Plot constraint lines
x1 = linspace(0, 200, 100);
y1 = 300 - 2*x1;               % From 2x + y = 300
plot(x1, y1, 'r', 'LineWidth', 2); 

x2 = linspace(0, 170, 100);
y2 = (509 - 3*x2) / 4;         % From 3x + 4y = 509
plot(x2, y2, 'g', 'LineWidth', 2);

x3 = linspace(0, 200, 100);
y3 = (812 - 4*x3) / 7;         % From 4x + 7y = 812
plot(x3, y3, 'b', 'LineWidth', 2);

% Feasible region corners
scatter(0, 300, 'MarkerFaceColor', 'blue');   
text(0, 300, '  A(0, 300)', 'FontSize', 9);

scatter(150, 0, 'MarkerFaceColor', 'red');   
text(150, 0, '  B(150, 0)', 'FontSize', 9);

scatter(92.5714, 114.8571, 'MarkerFaceColor', 'green'); 
text(92.57, 114.86, '  C(92.57, 114.86)', 'FontSize', 9);

scatter(59.25, 181.5, 'MarkerFaceColor', 'magenta'); 
text(59.25, 181.5, '  D(59.25, 181.5)', 'FontSize', 9);

scatter(0, 0, 'MarkerFaceColor', 'yellow');   
text(0, 0, '  O(0, 0)', 'FontSize', 9);

% Calculate Z at each vertex
Z_A = 50*0 + 60*300;           % = 18000
Z_B = 50*150 + 60*0;           % = 7500
Z_C = 50*92.5714 + 60*114.8571;% ≈ 12942.86
Z_D = 50*59.25 + 60*181.5;     % ≈ 13965.00
Z_O = 0;

disp('Z values at each point:');
fprintf('Z at (0, 300)       = %.2f\n', Z_A);
fprintf('Z at (150, 0)       = %.2f\n', Z_B);
fprintf('Z at (92.57, 114.86)= %.2f\n', Z_C);
fprintf('Z at (59.25, 181.5) = %.2f\n', Z_D);
fprintf('Z at (0, 0)         = %.2f\n', Z_O);

disp(' ');
disp(' Maximum Z = 18000 at point (0, 300)');
