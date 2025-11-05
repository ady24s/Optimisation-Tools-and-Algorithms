clc; clear; close all;

% Parameters
Npop = 50;      
max_iter = 1000;     
c1 = 2.05;             
c2 = 1.95;             
dim = 5;            
xmin = -10;         
xmax = 10;          
nRuns = 25;        
nFuncs = 5;        

% Variants (1 = Basic PSO, 2–7 = Chaotic Maps)
variants = ["Basic","Logistic","Circle","Kent","Piecewise","Sine","Sinusoidal"];
nVariants = length(variants);

% Storage array: (function, variant, run, iteration)
pso_results = zeros(nFuncs, nVariants, nRuns, max_iter);

% --- MAIN LOOP ---
for fnumber = 1:nFuncs
    for vType = 1:nVariants
        fprintf('\nRunning %s PSO for Function %d ...\n', variants(vType), fnumber);

        for run = 1:nRuns

            % === Initialization ===
            x = xmin + (xmax-xmin).*rand(Npop,dim);
            v = zeros(Npop,dim);
            lbest = x;
            lbest_val = zeros(Npop,1);
            for i=1:Npop
                lbest_val(i) = fobj(x(i,:),fnumber);
            end

            [gbest_val, idx] = min(lbest_val);
            gbest = lbest(idx,:);

            % --- Initialize chaotic sequence state ---
            xchaos = rand;  % initial seed

            % === Main PSO Loop ===
            for iter=1:max_iter
                for i=1:Npop
                    % --- Chaotic / Random Numbers --- switching out 
                    %r1 = rand(1,dim);
                    %r2 = rand(1,dim);
                    
                    [r1, xchaos] = chaotic_sequence(vType, xchaos, dim);
                    [r2, xchaos] = chaotic_sequence(vType, xchaos, dim);

                    % --- Velocity Update ---
                    v(i,:) = v(i,:) + c1*r1.*(lbest(i,:)-x(i,:)) + c2*r2.*(gbest-x(i,:));

                    % --- Position Update ---
                    x(i,:) = x(i,:) + v(i,:);
                    x(i,:) = max(min(x(i,:),xmax),xmin); % bound check

                    % --- Fitness ---
                    fit = fobj(x(i,:),fnumber);

                    % --- Local Best Update ---
                    if fit < lbest_val(i)
                        lbest(i,:) = x(i,:);
                        lbest_val(i) = fit;
                    end

                    % --- Global Best Update ---
                    if fit < gbest_val
                        gbest = x(i,:);
                        gbest_val = fit;
                    end
                end
                % Store Best at this Iteration
                pso_results(fnumber,vType,run,iter) = gbest_val;
            end
        end

        % --- Compute Statistics Across 25 Runs ---
        data = squeeze(pso_results(fnumber,vType,:,:)); % (run x iter)
        mean_vals = mean(data,1);
        best_vals = min(data,[],1);
        std_vals  = std(data,0,1);

        fprintf('%s - Function %d Results:\n', variants(vType), fnumber);
        fprintf('Mean of final best values: %.4f\n', mean(mean_vals));
        fprintf('Best of final best values: %.4f\n', min(best_vals));
        fprintf('Std of final best values : %.4f\n', mean(std_vals));

        % Store mean curves for plotting later
        meanCurves{fnumber,vType} = mean_vals;
    end

    % === Plot Iteration-wise Mean Convergence (Comparison) ===
    figure; hold on;
    for vType=1:nVariants
        plot(meanCurves{fnumber,vType}, 'LineWidth', 1.5);
    end
    title(['Function ' num2str(fnumber) ' - Mean Convergence (All Variants)']);
    xlabel('Iterations'); ylabel('Mean Best Value');
    legend(variants, 'Location','northeast');
    grid on;
end


%% Chaotic Sequence Generator
function [r, xchaos] = chaotic_sequence(vType, xchaos, dim)
    % Generate chaotic/random numbers depending on variant
    r = zeros(1,dim);
    for j=1:dim
        switch vType
            case 1 % Basic PSO (Random)
                xchaos = rand;
            case 2 % Logistic Map
                mu = 4; 
                xchaos = mu*xchaos*(1-xchaos);
            case 3 % Circle Map
                c = 0.5; k = 0.5;
                xchaos = mod(xchaos + c - (k/(2*pi))*sin(2*pi*xchaos), 1);
            case 4 % Kent Map
                xchaos = (1-abs(2*xchaos-1))/(1+abs(2*xchaos-1));
            case 5 % Piecewise Map
                p = 0.4;
                if xchaos < p
                    xchaos = xchaos/p;
                elseif xchaos < 0.5
                    xchaos = (xchaos-p)/(0.5-p);
                elseif xchaos < 1-p
                    xchaos = (1-p-xchaos)/(0.5-p);
                else
                    xchaos = (1-xchaos)/p;
                end
            case 6 % Sine Map
                alpha = 1;
                xchaos = alpha*sin(pi*xchaos);
            case 7 % Sinusoidal Map
                xchaos = sin(pi*xchaos);
        end
        r(j) = xchaos;  % Use updated value
    end
end
