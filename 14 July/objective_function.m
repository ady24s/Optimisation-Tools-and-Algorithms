%Exercise 2 Question 6
function f = objective_function(x1, x2, x3, x4)
    f = 0.6224 * x1 * x3 * x4 + 1.7781 * x2 * x3^2 + 3.1661 * x1^2 * x4 + 19.84 * x1^2 * x3;

    g1 = -x1 + 0.0193 * x3;
    g2 = -x3 + 0.00954 * x3;
    g3 = -pi * x3^2 * x4 - (4/3) * pi * x3^3 + 1296000;
    g4 = x4 - 240;

    if g1 > 0
        disp('Constraint g1 violated')
    end

    if g2 > 0
        disp('Constraint g2 violated')
    end

    if g3 > 0
        disp('Constraint g3 violated')
    end

    if g4 > 0
        disp('Constraint g4 violated')
    end

    if x1 < 0 || x1 > 99
        disp('x1 out of bounds')
    end

    if x2 < 0 || x2 > 99
        disp('x2 out of bounds')
    end

    if x3 < 10 || x3 > 200
        disp('x3 out of bounds')
    end

    if x4 < 10 || x4 > 200
        disp('x4 out of bounds')
    end
end

% sample use : f = objective_function(50, 50, 50, 50); x1 x2 x3 x4
