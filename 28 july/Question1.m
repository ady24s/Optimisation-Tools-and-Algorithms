x = linspace(-5,5);
y = linspace(0,0);
plot (x,y)
hold on;
plot (y,x)
grid on;

xlabel('X-axis');
ylabel('Y-axis');
title('Graphical Method - Maximize Z = 5x + 10y');

% Plot constraint lines
x1 = linspace(0, 2.5, 100);
y1 = (20 - 8*x1) / 5;    % From 8x + 5y = 20
plot(x1, y1, 'r', 'LineWidth', 2); 

x2 = linspace(0, 4, 100);
y2 = (20 - 5*x2) / 8;    % From 5x + 8y = 20
plot(x2, y2, 'g', 'LineWidth', 2);

% feasible region corners
scatter(0, 2.5, 'MarkerFaceColor', 'blue');   
text(0, 2.5, '  A(0, 2.5)', 'FontSize', 9);

scatter(2.5, 0, 'MarkerFaceColor', 'red');     
text(2.5, 0, '  B(2.5, 0)', 'FontSize', 9);

scatter(1.5385, 1.5385, 'MarkerFaceColor', 'green');  
text(1.5385, 1.5385, '  C(1.54, 1.54)', 'FontSize', 9);

scatter(0, 0, 'MarkerFaceColor', 'yellow');
text(0, 0, '  O(0, 0)', 'FontSize', 9);

% Calculate Z each vertex
Z_A = 5*0 + 10*2.5;   
Z_B = 5*2.5 + 10*0;          
Z_C = 5*1.5385 + 10*1.5385;  
Z_O = 0;

disp('Z values at each point:');
fprintf('Z at (0, 2.5)       = %.2f\n', Z_A);
fprintf('Z at (2.5, 0)       = %.2f\n', Z_B);
fprintf('Z at (1.54, 1.54)   = %.2f\n', Z_C);
fprintf('Z at (0, 0)         = %.2f\n', Z_O);

disp(' ');
disp(' Maximum Z = 25 at point (0, 2.5)');
