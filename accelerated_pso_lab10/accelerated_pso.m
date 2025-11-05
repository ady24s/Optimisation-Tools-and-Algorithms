Npop = 50;      
max_iter = 500;     
c2 = 1.95;             % Global best attraction
dim = 5;            
xmin = -10;         
xmax = 10;          
nRuns = 20;         
nFuncs = 5;  


pso_results = zeros(nFuncs, nRuns, max_iter);
apso_results = zeros(nFuncs, nRuns, max_iter);

funcNames = {'Sphere','Rosenbrock','Rastrigin','Griewank','Ackley'};

% Main loop over test functions
for fnumber = 1:nFuncs
    for run = 1:nRuns
        % --- Initialize positions and velocities ---
        x = xmin + (xmax-xmin).*rand(Npop,dim);
        v = zeros(Npop,dim);
        lbest = x;
        lbest_val = zeros(Npop,1);

        for i=1:Npop
            lbest_val(i) = fobj(x(i,:),fnumber);
        end
        [gbest_val, idx] = min(lbest_val);
        gbest = lbest(idx,:);

        % APSO initialization
        x_apso = x;
        v_apso = v;
        gbest_apso = gbest;
        gbest_val_apso = gbest_val;

        % --- Iteration loop ---
        for iter = 1:max_iter
            % ---- Standard PSO (friend-style) ----
            alpha = 2.05;
            r = rand(Npop, dim);
            v = alpha*(r-0.5) + c2*(repmat(gbest,Npop,1) - x); % No inertia
            x = x + v;
            x = max(min(x, xmax), xmin); % Clamp positions

            % Evaluate fitness
            fitness = zeros(Npop,1);
            for i=1:Npop
                fitness(i) = fobj(x(i,:),fnumber);
                if fitness(i) < lbest_val(i)
                    lbest_val(i) = fitness(i);
                    lbest(i,:) = x(i,:);
                end
            end
            [curr_min, idx_min] = min(lbest_val);
            if curr_min < gbest_val
                gbest_val = curr_min;
                gbest = lbest(idx_min,:);
            end
            pso_results(fnumber, run, iter) = gbest_val;

            % ---- Accelerated PSO (same style) ----
            alpha = 0.5;
            r_apso = rand(Npop, dim);
            v_apso = alpha*(r_apso-0.5) + c2*(repmat(gbest_apso,Npop,1) - x_apso);
            x_apso = x_apso + v_apso;
            x_apso = max(min(x_apso, xmax), xmin);

            % Evaluate fitness
            fitness_apso = zeros(Npop,1);
            for i=1:Npop
                fitness_apso(i) = fobj(x_apso(i,:),fnumber);
            end
            [curr_min_apso, idx_min_apso] = min(fitness_apso);
            if curr_min_apso < gbest_val_apso
                gbest_val_apso = curr_min_apso;
                gbest_apso = x_apso(idx_min_apso,:);
            end
            apso_results(fnumber, run, iter) = gbest_val_apso;
        end
    end

    % --- Statistics ---
    mean_pso = mean(squeeze(pso_results(fnumber,:,:)),1);
    mean_apso = mean(squeeze(apso_results(fnumber,:,:)),1);
    best_pso = min(squeeze(pso_results(fnumber,:,:)),[],1);
    best_apso = min(squeeze(apso_results(fnumber,:,:)),[],1);
    std_pso  = std(squeeze(pso_results(fnumber,:,:)),0,1);
    std_apso = std(squeeze(apso_results(fnumber,:,:)),0,1);

    % Display results
    fprintf('\n%s Function Results:\n', funcNames{fnumber});
    fprintf('PSO   -> Mean: %.6f  Best: %.6f  Std: %.6f\n', ...
        mean(mean_pso), min(best_pso), mean(std_pso));
    fprintf('APSO  -> Mean: %.6f  Best: %.6f  Std: %.6f\n', ...
        mean(mean_apso), min(best_apso), mean(std_apso));

    % Plot convergence
    figure;
    plot(mean_pso,'r','LineWidth',2); hold on;
    plot(mean_apso,'b','LineWidth',2);
    legend('PSO','Accelerated PSO');
    title(['Mean Convergence - ' funcNames{fnumber}]);
    xlabel('Iterations'); ylabel('Mean Best Value');
    grid on;
end
