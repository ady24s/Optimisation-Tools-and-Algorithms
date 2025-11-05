% Plot origin and axes
x = linspace(-100, 100);
y = linspace(0, 0);
plot(x, y, 'LineWidth', 2); 
hold on
plot(y, x, 'LineWidth', 2); 
grid on;

% Plot constraint lines
x1 = linspace(0, 50);
y1 = 50 - x1; 
plot(x1, y1, 'LineWidth', 2);

x2 = linspace(0, 30);
y2 = 90 - 3*x2; 
plot(x2, y2, 'LineWidth', 2);

% Plot feasible corner points
scatter(20, 30, 'MarkerFaceColor', 'green'); 
scatter(30, 0, 'MarkerFaceColor', 'red');     
scatter(0, 50, 'MarkerFaceColor', 'blue');   
scatter(0, 0, 'MarkerFaceColor', 'yellow');   

%  Evaluate objective function
z1 = 4*20 + 30; 
z2 = 4*30 + 0;
z3 = 4*0 + 50;
z4 = 4*0 + 0;   
