x = linspace(0,12,500);
v = box_volume(x);
plot(x, v, 'r-', 'LineWidth', 2);
xlabel('Cut size x (inches)');
ylabel('Box Volume (in^3)');
title('Open-Top Box Volume vs. Cut Size');
grid on;
