p = linspace(50, 200, 500);              % Price range from $50 to $200
R = car_rental_revenue(p);               % Calculate revenue

plot(p, R, 'r-', 'LineWidth', 2);
xlabel('Rental Price per Day ($)');
ylabel('Revenue ($)');
title('Revenue vs. Rental Price');
grid on;
