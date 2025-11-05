
N = 100;         
MaxIT = 500;     
D = 1;           
LB = -50;        
UB = 100;        

x = LB + (UB - LB) * rand(N, D);  
y = LB + (UB - LB) * rand(N, D);  

cost = x.^2 + y.^2;

[bestCost, bestIndex] = min(cost);
bestX = x(bestIndex);
bestY = y(bestIndex);

bestHistory = zeros(MaxIT, 1);

% Optimization loop
for it = 1:MaxIT
    for i = 1:N
        r = rand();  
        newX = x(i) + r * (bestX - x(i));
        newY = y(i) + r * (bestY - y(i));
        
        newCost = newX.^2 + newY.^2;
        
        if newCost < cost(i)
            x(i) = newX;
            y(i) = newY;
            cost(i) = newCost;
        end
    end
    

    [currentBestCost, currentBestIndex] = min(cost);
    if currentBestCost < bestCost
        bestCost = currentBestCost;
        bestX = x(currentBestIndex);
        bestY = y(currentBestIndex);
    end
    
    bestHistory(it) = bestCost;
end

fprintf('Best Fitness Value: %.4f\n', bestCost);
fprintf('Best X: %.4f\n', bestX);
fprintf('Best Y: %.4f\n', bestY);

figure;
plot(bestHistory, '-r','LineWidth', 3);
xlabel('Iteration');
ylabel('Best Fitness Value');
title('Best Value vs Iterations');
grid on;
