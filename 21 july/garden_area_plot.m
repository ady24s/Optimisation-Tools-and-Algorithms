x = linspace(0,50,500);
A = garden_area(x);

plot(x, A, 'b-', 'LineWidth', 2);
xlabel('Width perpendicular to rock wall (ft)');
ylabel('Garden Area (sq ft)');
title('Garden Area vs Width');
grid on;