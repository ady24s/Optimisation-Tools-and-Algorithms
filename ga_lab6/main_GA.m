num_inputs = 2;                    % Variable number of inputs
pop_size = 50;                     % Population size
max_iter = 200;                    % Maximum iterations
minMax = 'min';                    % Choose 'min' or 'max'

lower_bound = -10 * ones(1, num_inputs);
upper_bound = 10 * ones(1, num_inputs);

% Run for all 5 objective functions
for obj_choice = 1:5
    fprintf('\nObjective Function %d\n', obj_choice);
    
    f = @(x) objectiveFunction(x, obj_choice);

    % Initialize population
    pop = zeros(pop_size, num_inputs);
    fitness = zeros(1, pop_size);

    for i = 1:pop_size
        pop(i,:) = lower_bound + rand(1, num_inputs) .* (upper_bound - lower_bound);
        fitness(i) = f(pop(i,:));
    end

    best_fit = zeros(1, max_iter);

    % GA Loop
    for iter = 1:max_iter
        if minMax == "max"
            [~, idx] = sort(fitness, 'descend');
        else
            [~, idx] = sort(fitness, 'ascend');
        end
        best_fit(iter) = fitness(idx(1));

        % Crossover
        pop(idx(end-1), :) = pop(idx(1), :);
        pop(idx(end), :)   = pop(idx(2), :);

        % Mutation (mutate one gene of worst individual)
        mut_idx = randi([1 num_inputs]);
        pop(idx(end), mut_idx) = lower_bound(mut_idx) + rand * (upper_bound(mut_idx) - lower_bound(mut_idx));

        % Recalculate fitness
        for i = 1:pop_size
            fitness(i) = f(pop(i,:));
        end
    end

    disp("Best individual:");
    disp(pop(idx(1), :));
    disp("Best fitness:");
    disp(fitness(idx(1)));

    figure(obj_choice)
    plot(1:max_iter, best_fit, 'r', 'LineWidth', 2);
    title(['Objective Function ', num2str(obj_choice)]);
    xlabel('Iteration'); ylabel('Fitness');
end
