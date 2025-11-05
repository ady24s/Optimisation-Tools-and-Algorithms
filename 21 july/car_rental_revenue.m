function R = car_rental_revenue(p)
    % Revenue = price * number of cars rented
    n = 1000 - 5 * p;
    R = p .* n;
end
