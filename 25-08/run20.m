tempmax = 100;
tempmin = 1e-3;
alpha = 0.95;
imax = 100;
maxNFE = 10000;
K = 1;

Xmin = -10;
Xmax = 10;

nRuns = 20;
eval_points = floor(maxNFE / 100); % Points at which best values are recorded (every 100 NFEs)
all_runs_best_values = zeros(nRuns, eval_points); 

% Run Simulated Annealing n=20 times
for run = 1:nRuns
    gamma = Xmin + (Xmax - Xmin) * rand(1, 2); % Initial solution
    Eold = sum(gamma.^2); % Initial cost
    global_best = gamma;
    global_best_cost = Eold;
    global_best_values = zeros(1, eval_points);

    nfe = 1;
    temp = tempmax;
    eval_index = 1;

    while temp > tempmin && nfe < maxNFE
        for i = 1:imax
            gamma_new = successor_func(gamma, Xmin, Xmax, global_best);
            Enew = sum(gamma_new.^2);
            nfe = nfe + 1;

            delta = Enew - Eold;
            if delta > 0
                if rand() < exp(-delta / (K * temp))
                    gamma = gamma_new;
                    Eold = Enew;
                end
            else
                gamma = gamma_new;
                Eold = Enew;
            end

            % Update global best
            if Eold < global_best_cost
                global_best_cost = Eold;
                global_best = gamma;
            end

            % Store every 100 NFEs
            if mod(nfe, 100) == 0 && eval_index <= eval_points
                global_best_values(eval_index) = global_best_cost;
                eval_index = eval_index + 1;
            end

            if nfe >= maxNFE
                break;
            end
        end
        temp = alpha * temp; % Cooling
    end

    % Store the global best values of this run
    all_runs_best_values(run, :) = global_best_values;
end

% Average over all runs
average_best_values = mean(all_runs_best_values, 1);

% Plotting
figure;
plot(1:eval_points, average_best_values, 'LineWidth', 2);
xlabel('Function Evaluations (x100)');
ylabel('Average Global Best Cost');
title('Simulated Annealing (20 Runs Average Progress)');
grid on;
fprintf('Final Global Best Solution (gamma): [%f, %f]\n', global_best(1), global_best(2));
fprintf('Final Global Best Cost (sum of squares): %f\n', global_best_cost);
fprintf('Total Function Evaluations (nfe): %d\n', nfe);
