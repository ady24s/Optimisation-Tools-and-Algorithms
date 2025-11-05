x = linspace(0, 66, 500);        % Distance run from 0 to 66 miles
t = island_time(x);              % Time for each run distance

plot(x, t, 'g-', 'LineWidth', 2);
xlabel('Distance Run Along Shore (miles)');
ylabel('Total Time (hours)');
title('Time vs. Run Distance (Cabin to Island)');
grid on;
