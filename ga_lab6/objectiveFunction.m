function val = objectiveFunction(x, choice)
    switch choice
        case 1 % Sphere function (min at 0)
            val = sum(x.^2);
        case 2 % Rosenbrock function
            val = sum(100*(x(2:end) - x(1:end-1).^2).^2 + (1 - x(1:end-1)).^2);
        case 3 % Rastrigin function
            val = 10*length(x) + sum(x.^2 - 10*cos(2*pi*x));
        case 4 % Sum of absolute values
            val = sum(abs(x));
        case 5 % Custom: sum of sin(x) + x^2
            val = sum(sin(x) + x.^2);
        otherwise
            error('Invalid objective function choice.');
    end
end
