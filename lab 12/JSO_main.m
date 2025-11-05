Npop = 50;      
max_iter = 500; 
dim = 5;        

beta = 0.5;     
gamma = 0.1;    

xmin = -10;     
xmax = 10;      

Runs = 20;      
nFunctions = 5; 

FuncNames = {'Sphere', 'Rosenbrock', 'Rastrigin', 'Griewank', 'Ackley'};
BestVals = zeros(Runs, nFunctions);

for fnumber = 1:nFunctions
    for run = 1:Runs
        % Initialization using logistic map
        x = zeros(Npop, dim);
        for i = 1:Npop
            u = rand();
            for j = 1:dim
                for t = 1:10
                    u = 4*u*(1-u);
                end
                x(i,j) = xmin + u*(xmax - xmin);
            end
        end

        % Evaluate fitness
        fit = zeros(Npop,1);
        for i = 1:Npop
            fit(i) = fobj(x(i,:), fnumber);
        end

        [best_val, idx] = min(fit);
        best_pos = x(idx,:);
        mean_pos = mean(x);

        conv_curve = zeros(1, max_iter);

        % Main loop
        for it = 1:max_iter
            TC = (2*rand - 1) * abs(1 - it/max_iter);

            for i = 1:Npop
                if TC > 0
                    % Ocean current movement
                    r1 = rand(1,dim);
                    r2 = rand(1,dim);
                    new_x = x(i,:) + r1 .* (best_pos - (mean_pos .* r2 * beta));
                else
                    if rand < 0.5
                        % Type A swarm movement
                        new_x = x(i,:) + (xmax - xmin) * rand(1,dim) * gamma;
                    else
                        % Type B swarm movement
                        k = randi([1 Npop]);
                        while k == i
                            k = randi([1 Npop]);
                        end
                        if fobj(x(k,:), fnumber) >= fobj(x(i,:), fnumber)
                            new_x = x(i,:) + rand(1,dim) .* (x(k,:) - x(i,:));
                        else
                            new_x = x(i,:) + rand(1,dim) .* (x(i,:) - x(k,:));
                        end
                    end
                end

                % Boundary check
                for d = 1:dim
                    if new_x(d) < xmin
                        new_x(d) = xmin + (xmin - new_x(d));
                    elseif new_x(d) > xmax
                        new_x(d) = xmax - (new_x(d) - xmax);
                    end
                    new_x(d) = min(max(new_x(d), xmin), xmax);
                end

                % Evaluate new fitness
                new_fit = fobj(new_x, fnumber);

                if new_fit < fit(i)
                    x(i,:) = new_x;
                    fit(i) = new_fit;
                end

                if fit(i) < best_val
                    best_val = fit(i);
                    best_pos = x(i,:);
                end
            end

            mean_pos = mean(x);
            conv_curve(it) = best_val;
        end

        BestVals(run, fnumber) = best_val;

        if run == 1
            figure(fnumber);
            plot(conv_curve, 'LineWidth', 1.5);
            title(['Convergence - ' FuncNames{fnumber}]);
            xlabel('Iteration');
            ylabel('Best Fitness');
            grid on;
        end
    end

    fprintf('%s Function:\n', FuncNames{fnumber});
    fprintf('  Best = %.6e\n', min(BestVals(:,fnumber)));
    fprintf('  Mean = %.6e\n', mean(BestVals(:,fnumber)));
    fprintf('  Std  = %.6e\n\n', std(BestVals(:,fnumber)));
end
