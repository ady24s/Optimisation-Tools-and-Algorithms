
% Question 4 
n = 10; 
d = 2; 
LB = -100; 
UB = 100; 
random_array = g_random_array(n, d, LB, UB);

% Plot the values on a 2D surface
figure;
scatter(random_array(:,1), random_array(:,2), 'filled');
xlabel('Dimension 1');
ylabel('Dimension 2');
title('2D Scatter Plot of Random Values');
grid on;


%Function file: file name must match main function.
%Script + local functions: file name must match the script, not the local function inside.