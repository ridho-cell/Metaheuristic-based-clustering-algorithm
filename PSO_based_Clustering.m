function PSOClustering = PSO_based_Clustering(population, Y,nPop, nIteration, k_optimal)

new_PSOClustering.iteration = [];
new_PSOClustering.centroid = [];
new_PSOClustering.idx = [];
new_PSOClustering.fitness_value = [];
new_PSOClustering.time = [];
PSOClustering = repmat(new_PSOClustering,nIteration,1);
[population] = FunctionClustering(population,Y,nPop, k_optimal);
for i = 1:nPop
    population(i).velocity = repmat(0.001,size(population(i).centroid,1),size(population(i).centroid,2));
end
populationBest = population;

for i = 1:nIteration
    tic
    new_population.centroid = [];
    population2 = repmat(new_population,nPop,1);
    w = 0.8; c1 = 2; c2 = 2;
    for j = 1:nPop
        population(j).velocity = w*population(j).velocity+c1*rand*(populationBest(j).centroid-population(j).centroid)+c2*rand*(populationBest(1).centroid-population(j).centroid);
        populationBest(j).velocity = population(j).velocity;
        S0 = population(j).centroid + population(j).velocity;
        ub = max(Y);lb = min(Y);
        for i1 = 1:size(S0,1)
            for j1 = 1:size(S0,2)
                S0(i1,j1) = min(S0(i1,j1),ub(1,j1));
                S0(i1,j1) = max(S0(i1,j1),lb(1,j1));
            end
        end
        population2(j).centroid = S0;
    end
    [population,populationBest] = FunctionClusteringPSO(population, population2,Y,nPop,populationBest, k_optimal);
    PSOClustering(i).iteration = i;
    PSOClustering(i).centroid = populationBest(1).centroid;
    PSOClustering(i).idx = populationBest(1).idx;
    PSOClustering(i).fitness_value = populationBest(1).fitness_value;
    PSOClustering(i).time = toc;
    disp(sprintf('\n PSO-Clustering (iteration = %.0f Fitness value = %.4f)',i, populationBest(1).fitness_value));
end
end

function [population,populationBest] = FunctionClusteringPSO(population, population2,Y,nPop,populationBest, k_optimal)

for i = 1:nPop
    idx = [];
    silhouette_score = [];
    for j = 1:size(Y,1)
        distance_to_centroid = [];
        for k = 1:k_optimal
            distance_to_centroid = [distance_to_centroid;pdist([Y(j,:);population2(i).centroid(k,:)])];
        end
        [~,position] = min(distance_to_centroid);
        idx = [idx;position];
    end
    silhouette_score = (mean(silhouette(Y,idx))+1)/2;
    population2(i).idx = idx;
    population2(i).fitness_value = silhouette_score;
    population2(i).velocity = population(i).velocity;
    X1 = population(i).fitness_value;
    Y1 = population2(i).fitness_value;
    if X1 <= Y1 
       populationBest(i) = population2(i);
    else
       populationBest(i) = population(i);
    end
end
population = population2;
vector_silhouette = [ [1:1:nPop]' vertcat(populationBest.fitness_value)];
[~,index] = sortrows(vector_silhouette,2,'descend');
population = population(index);
populationBest = populationBest(index);
end