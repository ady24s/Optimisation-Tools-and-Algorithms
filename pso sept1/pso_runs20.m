Npop = 50;      
max_iter = 500;     
c1 = 2.05;             
c2 = 1.95;             
dim = 5;            
xmin = -10;         
xmax = 10;          
nRuns = 20;          % Number of independent runs
nFuncs = 5;          % Number of objective functions

% Storage arrays
pso_results = zeros(nFuncs, nRuns, max_iter);

for fnumber = 1:nFuncs
    for run = 1:nRuns
        
        % Initialize positions and velocities
        x = xmin + (xmax-xmin).*rand(Npop,dim);
        v = zeros(Npop,dim);                   
        
        % Initialize local bests
        lbest = x;                                  
        lbest_val = zeros(Npop,1);             
        
        for i=1:Npop
            lbest_val(i) = fobj(x(i,:),fnumber);
        end
        
        % Initialize global best
        [gbest_val, idx] = min(lbest_val);         
        gbest = lbest(idx,:);
        
        % Main PSO Loop
        for iter=1:max_iter
            for i=1:Npop
                % Velocity update
                r1 = rand(1,dim);
                r2 = rand(1,dim);
                v(i,:) = v(i,:) + c1*r1.*(lbest(i,:)-x(i,:)) + c2*r2.*(gbest-x(i,:));
                
                % Position update 
                x(i,:) = x(i,:) + v(i,:);
                
                % Evaluate fitness
                fit = fobj(x(i,:),fnumber);
                
                % Update local best
                if fit < lbest_val(i)
                    lbest(i,:) = x(i,:);
                    lbest_val(i) = fit;
                end
                
                % Update global best
                if fit < gbest_val
                    gbest = x(i,:);
                    gbest_val = fit;
                end
            end
            
            % Store best value at this iteration
            pso_results(fnumber, run, iter) = gbest_val;
        end
    end
    
    % Compute statistics across 20 runs
    mean_vals = mean(squeeze(pso_results(fnumber,:,:)),1);
    best_vals = min(squeeze(pso_results(fnumber,:,:)),[],1);
    std_vals  = std(squeeze(pso_results(fnumber,:,:)),0,1);
    
    % Display summary
    fprintf('\nFunction %d Results (PSO):\n', fnumber);
    fprintf('Mean of final best values: %.4f\n', mean(mean_vals));
    fprintf('Best of final best values: %.4f\n', min(best_vals));
    fprintf('Std of final best values : %.4f\n', mean(std_vals));
    
    % Plot mean convergence curve
    figure;
    plot(mean_vals,'r','LineWidth',2); 
    title(['PSO Mean Convergence - Function ' num2str(fnumber)]);
    xlabel('Iterations'); ylabel('Mean Best Value');
end
