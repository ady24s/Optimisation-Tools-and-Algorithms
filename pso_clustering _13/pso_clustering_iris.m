%% PSO Clustering on Iris Dataset (No Toolbox Required)
clc; clear; close all;

%% Step 1: Load Dataset (Safe & Compatible)
try
    % Try to load built-in Iris dataset
    load fisheriris;         % loads 'meas' (150x4) and 'species'
    X = meas;                % 150x4 features
    disp('Loaded built-in Fisher Iris dataset.');
catch
    % If not found, download from UCI repository
    disp('Downloading Iris dataset from UCI repository...');
    url = 'https://archive.ics.uci.edu/ml/machine-learning-databases/iris/iris.data';

    % Force MATLAB to read as text
    options = weboptions('ContentType', 'text');
    rawText = webread(url, options);

    % Split text into lines
    lines = splitlines(string(rawText));
    lines(cellfun('isempty', lines)) = [];  % remove empty lines

    % Parse numeric values (first 4 columns)
    numRows = numel(lines);
    values = zeros(numRows, 4);
    for i = 1:numRows
        parts = split(lines(i), ',');
        if numel(parts) >= 4
            values(i,:) = str2double(parts(1:4));
        end
    end

    % Clean data (remove NaNs)
    X = values(~any(isnan(values),2), :);
    disp('Loaded Iris dataset from UCI successfully.');
end

[n, d] = size(X);
K = 3;   % Number of clusters (Iris has 3 natural classes)

%% Step 2: PSO Parameters
numParticles = 30;       % Swarm size
maxIter = 100;           % Iterations
w = 0.72;                % Inertia weight
c1 = 1.5;                % Cognitive coefficient
c2 = 1.5;                % Social coefficient

%% Step 3: Initialize Particles
pos = zeros(numParticles, K*d);   % Position: flattened centroids
vel = zeros(numParticles, K*d);   % Velocity
for i = 1:numParticles
    idx = randperm(n, K);                     % Random centroids from data
    pos(i,:) = reshape(X(idx,:)', 1, []);     % Flatten to 1x(K*d)
    vel(i,:) = 0.1 * randn(1, K*d);           % Small random initial velocity
end

pBest = pos;                      % Personal best positions
pBestVal = inf(numParticles, 1);  % Personal best fitness values
[gBestVal, gBestIdx] = deal(inf, 1);
gBest = pos(1,:);                 % Global best position

bestHistory = zeros(maxIter, 1);  % For convergence plot

%% Step 4: PSO Main Loop
for iter = 1:maxIter
    for i = 1:numParticles
        % Reshape to K x d centroids
        centroids = reshape(pos(i,:), d, K)';

        % Compute fitness (sum of distances)
        f = fitnessFunction(X, centroids, K);

        % Update personal best
        if f < pBestVal(i)
            pBestVal(i) = f;
            pBest(i,:) = pos(i,:);
        end

        % Update global best
        if f < gBestVal
            gBestVal = f;
            gBest = pos(i,:);
        end
    end

    % Record best fitness
    bestHistory(iter) = gBestVal;

    % Update velocity and position for each particle
    for i = 1:numParticles
        r1 = rand(1, K*d);
        r2 = rand(1, K*d);
        vel(i,:) = w * vel(i,:) ...
                 + c1 * r1 .* (pBest(i,:) - pos(i,:)) ...
                 + c2 * r2 .* (gBest - pos(i,:));

        pos(i,:) = pos(i,:) + vel(i,:);

        % Keep centroids inside feature range
        for dim = 1:d
            minVal = min(X(:,dim));
            maxVal = max(X(:,dim));
            pos(i, dim:d:end) = max(min(pos(i, dim:d:end), maxVal), minVal);
        end
    end

    fprintf('Iteration %d/%d | Best Fitness = %.4f\n', iter, maxIter, gBestVal);
end

%% Step 5: Extract Final Clusters
finalCentroids = reshape(gBest, d, K)';  % Reshape to K x d
D = euclideanDistance(X, finalCentroids); % Custom distance function
[~, clusterLabels] = min(D, [], 2);

%% Step 6: Visualization (PCA: 4D -> 2D)
[coeff, score] = pca(X);
figure;
gscatter(score(:,1), score(:,2), clusterLabels, 'rgb', 'o', 8);
hold on;
centroidPC = (finalCentroids - mean(X)) * coeff(:,1:2);
scatter(centroidPC(:,1), centroidPC(:,2), 150, 'kx', 'LineWidth', 2);
title('PSO Clustering on Iris Dataset (PCA Reduced)');
xlabel('Principal Component 1'); ylabel('Principal Component 2');
legend('Cluster 1','Cluster 2','Cluster 3','Centroids');
hold off;

%% Step 7: Convergence Plot
figure;
plot(bestHistory, 'LineWidth', 2);
xlabel('Iteration'); ylabel('Best Fitness');
title('PSO Clustering Convergence Curve');

%% Step 8: Output Results
fprintf('\nFinal Global Best Fitness: %.4f\n', gBestVal);
disp('Final Cluster Centroids:');
disp(finalCentroids);

%% --- Fitness Function ---
function J = fitnessFunction(X, centroids, K)
    % Compute total distance manually (no pdist2)
    D = euclideanDistance(X, centroids);
    [~, idx] = min(D, [], 2);
    J = 0;
    for k = 1:K
        J = J + sum(D(idx==k, k));
    end
end

%% --- Custom Euclidean Distance Function (No Toolbox) ---
function D = euclideanDistance(A, B)
    % A: n x d, B: K x d
    n = size(A,1);
    K = size(B,1);
    D = zeros(n, K);
    for i = 1:K
        diff = A - B(i,:);
        D(:,i) = sqrt(sum(diff.^2, 2));
    end
end
