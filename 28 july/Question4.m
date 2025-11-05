% Axes
x = linspace(-50, 300);
y = linspace(0, 0);
plot(x, y)  % X-axis
hold on;
plot(y, x)  % Y-axis
grid on;

xlabel('X-axis');
ylabel('Y-axis');
title('Graphical Method - Maximize Z = 100x + 40y');

% Plot constraint lines
x1 = linspace(0, 200, 100);
y1 = (1000 - 5*x1) / 2;    % From 5x + 2y = 1000
plot(x1, y1, 'r', 'LineWidth', 2); 

x2 = linspace(0, 300, 100);
y2 = (900 - 3*x2) / 2;     % From 3x + 2y = 900
plot(x2, y2, 'g', 'LineWidth', 2);

x3 = linspace(0, 500, 100);
y3 = (500 - x3) / 2;       % From x + 2y = 500
plot(x3, y3, 'b', 'LineWidth', 2);

% Feasible region corners
scatter(0, 250, 'MarkerFaceColor', 'blue');   
text(0, 250, '  A(0, 250)', 'FontSize', 9);

scatter(0, 450, 'MarkerFaceColor', 'cyan');   
text(0, 450, '  B(0, 450)', 'FontSize', 9);

scatter(50, 375, 'MarkerFaceColor', 'green'); 
text(50, 375, '  C(50, 375)', 'FontSize', 9);

scatter(200, 150, 'MarkerFaceColor', 'magenta'); 
text(200, 150, '  D(200, 150)', 'FontSize', 9);

scatter(125, 187.5, 'MarkerFaceColor', 'red'); 
text(125, 187.5, '  E(125, 187.5)', 'FontSize', 9);

scatter(0, 0, 'MarkerFaceColor', 'yellow');
text(0, 0, '  O(0, 0)', 'FontSize', 9);

% Calculate Z at each vertex
Z_A = 100*0 + 40*250;           % = 10000
Z_B = 100*0 + 40*450;           % = 18000
Z_C = 100*50 + 40*375;          % = 20000
Z_D = 100*200 + 40*150;         % = 26000
Z_E = 100*125 + 40*187.5;       % = 20000
Z_O = 0;

disp('Z values at each point:');
fprintf('Z at (0, 250)       = %.2f\n', Z_A);
fprintf('Z at (0, 450)       = %.2f\n', Z_B);
fprintf('Z at (50, 375)      = %.2f\n', Z_C);
fprintf('Z at (200, 150)     = %.2f\n', Z_D);
fprintf('Z at (125, 187.5)   = %.2f\n', Z_E);
fprintf('Z at (0, 0)         = %.2f\n', Z_O);

disp(' ');
disp(' Maximum Z = 26000 at point (200, 150)');
