D = input('Enter number of variables (D): ');
LBval = input('Enter lower bound value: ');
UBval = input('Enter upper bound value: ');

LB = LBval * ones(1, D);     
UB = UBval * ones(1, D);     

Npop = 50;                  
Maxiter = 200;             
CR = 0.6;                  
MR = 0.05;                 
n_runs = 20;                % Number of independent runs

all_runs_best = zeros(Maxiter, n_runs);

for run = 1:n_runs
    X = zeros(Npop, D);         
    fitness = zeros(Npop, 1);   

    for i = 1:Npop
        for j = 1:D 
            X(i,j) = LB(j) + rand * (UB(j) - LB(j));
        end
        fitness(i) = fobj(X(i,:));
    end

    best_fitness = zeros(Maxiter, 1); % Track best fitness per iteration

    % Step 2: Main GA loop
    for it = 1:Maxiter
        for i = 1:Npop
            r1 = i;
            while r1 == i
                r1 = randi(Npop);
            end

            xi = X(i,:);
            xr1 = X(r1,:);
            child = xi;

            % Crossover
            if rand < CR
                point = ceil(D / 2);
                child(1:point) = xr1(1:point);
            end

            % Mutation
            r2 = randi(D);
            if rand < MR
                child(r2) = LB(r2) + rand * (UB(r2) - LB(r2));
            end

            % Greedy Replacement
            f_child = fobj(child);
            if f_child < fitness(i)
                X(i,:) = child;
                fitness(i) = f_child;
            end
        end

        % Sort by fitness
        [fitness, sort_idx] = sort(fitness);
        X = X(sort_idx, :);

        best_fitness(it) = fitness(1);
    end

    % Store best fitness of this run
    all_runs_best(:, run) = best_fitness;
    fprintf('Run %d completed. Best final fitness: %.6f\n', run, best_fitness(end));
end

% Compute average of best fitnesses over all runs
avg_best_fitness = mean(all_runs_best, 2);

figure;
plot(1:Maxiter, avg_best_fitness, 'LineWidth', 2);
xlabel('Iteration');
ylabel('Average Best Fitness');
title(sprintf('Average Best Fitness over %d Runs', n_runs));
grid on;
