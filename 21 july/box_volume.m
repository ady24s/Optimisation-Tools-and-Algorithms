function volume = box_volume(x)

if any(x < 0 | x > 12)
    error('x must be in the range (0, 12) to ensure positive volume.');
end
volume = x .* (36 - 2*x) .* (24 - 2*x);

end