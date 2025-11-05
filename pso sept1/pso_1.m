Npop = 50;      
max_iter = 500;     
c1 = 2;             
c2 = 2;             
dim = 5;            
xmin = -10;         
xmax = 10;          

% Run PSO for all 5 objective functions
for fnumber = 1:5
    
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
            %Velocity update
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
        
        disp(['Function ' num2str(fnumber) ', Iteration ' num2str(iter) ' Best Value = ' num2str(gbest_val)]);
    end
    
    % Display final result for this function
    disp(['Best solution found for function ' num2str(fnumber) ':']);
    disp(gbest);
    disp('Best objective value:');
    disp(gbest_val);
end

