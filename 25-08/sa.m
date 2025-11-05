tempmax = 100;
tempmin = 1e-3;
alpha = 0.95;
imax = 100;
maxNFE = 10000; %Total number of function evaluations allowed.
K = 1;

Xmin = -10;
Xmax = 10; 

gamma = Xmin + (Xmax - Xmin) * rand(1, 2); %random initial solution
Eold = sum(gamma.^2);  % objective function

global_best = gamma;
global_best_cost = Eold;
global_best_values = [];

nfe = 1;
temp = tempmax;

% Simulated Annealing Loop
while temp > tempmin && nfe < maxNFE
    for i = 1:imax
        gamma_new = successor_func(gamma, Xmin, Xmax, global_best);
        Enew = sum(gamma_new.^2);
        nfe = nfe + 1;

        delta = Enew - Eold;
        if delta > 0
            if rand() >= exp(-delta / (K * temp))
                % Bad move rejected (
            else
                % Bad move accepted
                gamma = gamma_new;
                Eold = Enew;
            end
        else
            % Good move accepted
            gamma = gamma_new;
            Eold = Enew;
        end

        % Update global best
        if Eold < global_best_cost
            global_best_cost = Eold;
            global_best = gamma;
        end

        % Store for plot every 100 NFEs
        if mod(nfe, 100) == 0
            global_best_values = [global_best_values, global_best_cost];
        end

        % Stop if max NFE reached
        if nfe >= maxNFE
            break;
        end
    end

    % Cooling step
    temp = alpha * temp;
end

% Plotting the global best values
figure;
plot(global_best_values, 'LineWidth', 2);
xlabel('Function Evaluations (x100)');
ylabel('Global Best Cost');
title('Simulated Annealing Progress');
grid on;
fprintf('Final Global Best Solution (gamma): [%f, %f]\n', global_best(1), global_best(2));
fprintf('Final Global Best Cost (sum of squares): %f\n', global_best_cost);
fprintf('Total Function Evaluations (nfe): %d\n', nfe);
