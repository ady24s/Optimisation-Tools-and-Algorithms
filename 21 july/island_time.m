function t = island_time(x)
    run_speed = 88;     % mph
    swim_speed = 33;    % mph

    shore_distance = 66;  
    island_north = 22;    

    % Distance run on shore: x
    % Distance swam: hypotenuse from (x, 0) to (0, 22)
    swim_distance = sqrt((shore_distance - x).^2 + island_north^2);

    % Time = distance / speed
    t = x / run_speed + swim_distance / swim_speed;
end
