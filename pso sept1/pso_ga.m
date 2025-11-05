Npop = 50;          % Population size for both GA & PSO
max_iter = 500;     % Number of iterations
c1 = 2; c2 = 2;     % PSO coefficients
CR = 0.6; MR = 0.05; % GA crossover & mutation rates
dim = 5;            % Number of variables
xmin = -10; xmax = 10;
nRuns = 20;         % Independent runs
nFuncs = 5;         % Number of objective functions

% Storage arrays
pso_results = zeros(nFuncs, nRuns, max_iter);
ga_results  = zeros(nFuncs, nRuns, max_iter);

% PSO 
w = 0.7;  % inertia weight
v_max = 0.5*(xmax-xmin);

for iter = 1:max_iter
    for i = 1:Npop
        r1 = rand(1,dim); r2 = rand(1,dim);
        v(i,:) = w*v(i,:) + c1*r1.*(lbest(i,:)-x(i,:)) + c2*r2.*(gbest-x(i,:));
        % velocity clamping
        v(i,:) = max(min(v(i,:), v_max), -v_max);

        x(i,:) = x(i,:) + v(i,:);
        fit = fobj(x(i,:), fnumber);

        % local best
        if fit < lbest_val(i)
            lbest(i,:) = x(i,:);
            lbest_val(i) = fit;
        end

        % global best
        if fit < gbest_val
            gbest = x(i,:);
            gbest_val = fit;
        end
    end
    pso_results(fnumber, run, iter) = gbest_val;
end


% GA (Unified with fnumber)
for fnumber = 1:nFuncs
    LB = xmin*ones(1, dim); 
    UB = xmax*ones(1, dim);

    for run = 1:nRuns
        % Initialize population
        X = LB + (UB-LB).*rand(Npop, dim);
        fitness = zeros(Npop,1);
        for i = 1:Npop
            fitness(i) = fobj(X(i,:), fnumber);
        end
        best_fitness = zeros(max_iter,1);

        % Main GA loop
        for iter = 1:max_iter
            for i = 1:Npop
                % Select random partner for crossover
                r1 = i; 
                while r1 == i
                    r1 = randi(Npop);
                end

                xi = X(i,:); 
                xr1 = X(r1,:); 
                child = xi;

                % Crossover
                if rand < CR
                    point = ceil(dim/2);
                    child(1:point) = xr1(1:point);
                end

                % Mutation
                r2 = randi(dim);
                if rand < MR
                    child(r2) = LB(r2) + rand*(UB(r2)-LB(r2));
                end

                % Evaluate child fitness using fnumber
                f_child = fobj(child, fnumber);

                % Greedy replacement
                if f_child < fitness(i)
                    X(i,:) = child;
                    fitness(i) = f_child;
                end
            end

            % Sort population by fitness
            [fitness, sort_idx] = sort(fitness);
            X = X(sort_idx,:);
            best_fitness(iter) = fitness(1);
        end

        % Store best fitness of this run
        ga_results(fnumber, run, :) = best_fitness;
    end
end


% Analysis & Comparison 
for fnumber = 1:nFuncs
    % PSO statistics
    pso_mean = mean(squeeze(pso_results(fnumber,:,:)),1);
    pso_best = min(squeeze(pso_results(fnumber,:,:)),[],1);
    pso_std  = std(squeeze(pso_results(fnumber,:,:)),0,1);

    % GA statistics
    ga_mean = mean(squeeze(ga_results(fnumber,:,:)),1);
    ga_best = min(squeeze(ga_results(fnumber,:,:)),[],1);
    ga_std  = std(squeeze(ga_results(fnumber,:,:)),0,1);

    % Display results
    fprintf('\nFunction %d Comparison:\n', fnumber);
    fprintf('PSO - Mean: %.4f, Best: %.4f, Std: %.4f\n', mean(pso_mean), min(pso_best), mean(pso_std));
    fprintf('GA  - Mean: %.4f, Best: %.4f, Std: %.4f\n', mean(ga_mean), min(ga_best), mean(ga_std));

    % Plot iteration-wise mean curve
    figure;
    plot(1:max_iter, pso_mean, 'r', 'LineWidth', 2); hold on;
    plot(1:max_iter, ga_mean, 'b', 'LineWidth', 2);
    title(['Function ', num2str(fnumber), ' - Iteration-wise Mean Comparison']);
    xlabel('Iterations'); ylabel('Mean Best Value');
    legend('PSO', 'GA'); grid on;
end
