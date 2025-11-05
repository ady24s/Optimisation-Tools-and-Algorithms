function A = garden_area(x)
    if any(x <= 0 | x >= 50)
        disp('x must be between 0 and 50 ft.');
    end

    y = 100 - 2*x;
    A = x .* y;
end
