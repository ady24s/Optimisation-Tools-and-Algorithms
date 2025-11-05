%Multiplicative Cooling next_temp=alpha*temp

dim = 5; % Number of dimensions
temp_max = 100;
temp_min = 1e-3;
alpha = 0.95; % Cooling rate
imax = 100;   % Iterations per temperature
K = 1;        % Boltzmann constant
nfe = 0;      % Number of function evaluations
max_nfe = 10000;

% Initial solution
x = rand(1, dim) * 10 - 5;  % Random initial solution in [-5,5]
Eold = cost(x);
x_best = x;
Ebest = Eold;

record = [];
steps = [];

% Main loop
temp = temp_max;
while temp > temp_min && nfe < max_nfe
    for i = 1:imax
        % Successor function: greedy move
        x_new = x + (x_best - x) .* rand(1, dim);
        
        % Cost of new solution
        Enew = cost(x_new);
        nfe = nfe + 1;
        
        % Delta
        delta = Enew - Eold;

        % Acceptance condition
        if delta > 0
            if rand() >= exp(-delta / (K * temp))
                % Reject move
            else
                % Accept bad move
                x = x_new;
                Eold = Enew;
            end
        else
            % Accept good move
            x = x_new;
            Eold = Enew;
        end

        % Update global best
        if Enew < Ebest
            Ebest = Enew;
            x_best = x_new;
        end

        % Track every 100 evaluations
        if mod(nfe, 100) == 0
            record(end+1) = Ebest;
            steps(end+1) = nfe;
        end

        if nfe >= max_nfe
            break;
        end
    end
    % Cooling schedule
    temp = alpha * temp;
end

% Plot global best values
plot(steps, record, 'LineWidth', 2);
xlabel('Function Evaluations');
ylabel('Best Cost');
title('Global Best vs Function Evaluations');
grid on;

