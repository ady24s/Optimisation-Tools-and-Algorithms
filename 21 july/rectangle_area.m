function A = rectangle_area(x)
    y = sqrt(1 - (x.^2)/4);
    A = 4 * x .* y;
end
