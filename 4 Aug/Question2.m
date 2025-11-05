N = 100;          
D = 2;            
LB = -50;         
UB = 100;         

% Initial population
population = LB + (UB - LB) * rand(N, D);

%Opposition Population
opposite_pop = (UB + LB) - population;

% Cost function (Z = x^2 + y^2)
cost_pop = population(:,1).^2 + population(:,2).^2;
cost_opp = opposite_pop(:,1).^2 + opposite_pop(:,2).^2;

%  Combine both populations
all_pop = [population; opposite_pop];
all_cost = [cost_pop; cost_opp];


[sorted_cost, sorted_idx] = sort(all_cost); % SOrt all solution by the cost
best_pop = all_pop(sorted_idx(1:N), :); % pick the best n soln to form new population

subplot(1,2,1);
scatter(population(:,1), population(:,2), 'filled');
title('Initial Population');
xlabel('X'); ylabel('Y'); grid on;

subplot(1,2,2);
scatter(best_pop(:,1), best_pop(:,2), 'filled');
title('After OBL');
xlabel('X'); ylabel('Y'); grid on;
