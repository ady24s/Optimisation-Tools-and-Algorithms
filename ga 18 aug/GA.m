D = input('Enter number of variables (D): ');
LBval = input('Enter lower bound value: ');
UBval = input('Enter upper bound value: ');

LB = LBval * ones(1, D);     
UB = UBval * ones(1, D);     

Npop = 50;                   
Maxiter = 200;               
CR = 0.6;                    
MR = 0.05;    


X = zeros(Npop, D);          % This matrix holds all individuals (solutions).Initially filled with zeros.
fitness = zeros(Npop, 1);    % Fitness values

for i = 1:Npop
    for j = 1:D 
        X(i,j) = LB(j) + rand * (UB(j) - LB(j));
    end
    fitness(i) = fobj(X(i,:));
end

best_fitness = zeros(Maxiter, 1); % To store best fitness per iteration

%Main GA loop
for it = 1:Maxiter
    for i = 1:Npop
        % Choose another individual r1 ≠ i
        r1 = i;
        while r1 == i
            r1 = randi(Npop);
        end

        xi = X(i,:);
        xr1 = X(r1,:);
        child = xi;  % Start from parent
        % Crossover: Half of the vector
        if rand < CR
            point = ceil(D / 2);
            child(1:point) = xr1(1:point);
        end

        % Mutation: one random dimension
        r2 = randi(D);
        if rand < MR
            child(r2) = LB(r2) + rand * (UB(r2) - LB(r2));
        end

        % Evaluate and greedy replacement
        f_child = fobj(child);
        if f_child < fitness(i)
            X(i,:) = child;
            fitness(i) = f_child;
        end
    end

 % Sort population by ascending fitness (best first)
    [fitness, sort_idx] = sort(fitness);
    X = X(sort_idx, :);

    % Store and print best solution
    best_fitness(it) = fitness(1);
    fprintf('Iteration %d: Best Fitness = %.6f\n', it, fitness(1));
end

% Step 4: Plot best fitness over generations
figure;
plot(1:Maxiter, best_fitness, 'LineWidth', 2);
xlabel('Iteration');
ylabel('Best Fitness');
title('Best Fitness Over Iterations');
grid on;