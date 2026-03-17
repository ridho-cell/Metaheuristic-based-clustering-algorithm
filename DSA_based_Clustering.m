function [DSAClustering, population] = DSA_based_Clustering(population, Y,nPop, nIteration, k_optimal)

new_DSAClustering.iteration = [];
new_DSAClustering.centroid = [];
new_DSAClustering.idx = [];
new_DSAClustering.fitness_value = [];
new_DSAClustering.time = [];
DSAClustering = repmat(new_DSAClustering,nIteration,1);
[population] = FunctionClustering(population,Y,nPop, k_optimal);
for i = 1:nIteration
    tic
    p1 = 0.3*rand;
    p2 = 0.3*rand;
    gammaScale = 1/gamrnd(1,0.5);
    new_population.centroid = [];
    population2 = repmat(new_population,nPop,1);
    for j = 1:nPop
        S = population(j).centroid;
        D = population(randperm(5,1)).centroid;
        X = mappingMatrix(S,p1,p2);
        S0 = S + (X.*gammaScale).*(D-S);
        population2(j).centroid = S0;
    end
    [population] = FunctionClustering2(population, population2,Y,nPop, k_optimal);
    DSAClustering(i).iteration = i;
    DSAClustering(i).centroid = population(1).centroid;
    DSAClustering(i).idx = population(1).idx;
    DSAClustering(i).fitness_value = population(1).fitness_value;
    DSAClustering(i).time = toc;
    disp(sprintf('\n DSA-Clustering (iteration %.0f Fitness value = %.4f)',i, population(1).fitness_value));
end

end

function X = mappingMatrix(S,p1,p2)
X = S.*0;
if rand < rand
    if rand < p1
        for i = 1:size(X,1)
            for j = 1:size(X,2)
                if rand < rand
                    X(i,j) = 1;
                end
            end
        end
    else
        for i = 1:size(X,1)
            position = randperm(size(X,2),1);
            X(i,position) = 1;
        end
    end
else
    k = ceil(p2*size(X,2));
    for i = 1:size(X,1)
        position = randperm(size(X,2),k);
        X(i,position) = 1;
    end
end
end