N = 100;          
D = 2;            
LB = -50;         
UB = 100;         

population = LB + (UB - LB) * rand(N, D);

figure;
scatter(population(:,1), population(:,2), 'filled');
xlabel('Dimension 1');
ylabel('Dimension 2');
title('Population Distribution in 2-D Area');
grid on;
