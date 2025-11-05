function gamma_new = successor_func(gamma, Xmin, Xmax, global_best)
    % Generate a random point in domain
    XB = Xmin + 2*(Xmax - Xmin) * rand(size(gamma));
   
    % Greedy + exploratory update
    gamma_new = gamma + (XB - gamma) .* rand(size(gamma));
    
    % Clamp to bounds
    gamma_new = max(min(gamma_new, Xmax), Xmin);
end