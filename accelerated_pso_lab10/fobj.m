function val = fobj(x, fnumber)
    % fobj - Benchmark Objective Functions
    % x        : input vector
    % fnumber  : which objective function to use
    
    switch fnumber
        case 1
            % Sphere Function
            % Minimum = 0 at x = (0,...,0)
            val = sum(x.^2);
            
        case 2
            % Rosenbrock Function
            % Minimum = 0 at x = (1,...,1)
            val = sum(100*(x(2:end) - x(1:end-1).^2).^2 + (x(1:end-1)-1).^2);
            
        case 3
            % Rastrigin Function
            % Minimum = 0 at x = (0,...,0)
            val = sum(x.^2 - 10*cos(2*pi*x) + 10);
            
        case 4
            % Griewank Function
            % Minimum = 0 at x = (0,...,0)
            val = 1 + (sum(x.^2)/4000) - prod(cos(x./sqrt(1:numel(x))));
            
        case 5
            % Ackley Function
            % Minimum = 0 at x = (0,...,0)
            a = 20; b = 0.2; c = 2*pi;
            n = numel(x);
            val = -a*exp(-b*sqrt(sum(x.^2)/n)) ...
                  -exp(sum(cos(c*x))/n) + a + exp(1);
            
        otherwise
            error('Invalid function number. Choose fnumber = 1 to 5.');
    end
end
