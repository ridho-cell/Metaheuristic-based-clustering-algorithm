function GWOClustering = GWO_based_Clustering(population, Y,nPop, nIteration, k_optimal)

new_GWOClustering.iteration = [];
new_GWOClustering.centroid = [];
new_GWOClustering.idx = [];
new_GWOClustering.fitness_value = [];
new_GWOClustering.time = [];
GWOClustering = repmat(new_GWOClustering,nIteration,1);
[population] = FunctionClustering(population,Y,nPop, k_optimal);
for i = 1:nIteration
    tic
    new_population.centroid = [];
    population2 = repmat(new_population,nPop,1);
    for j = 1:nPop
        X1 = population(1).centroid; X2 = population(2).centroid; X3 = population(3).centroid;
        c1 = 2*rand(size(population(1).centroid,1),size(population(1).centroid,2));c2 = 2*rand(size(population(1).centroid,1),size(population(1).centroid,2));c3 = 2*rand(size(population(1).centroid,1),size(population(1).centroid,2));
        a1 = 2*(2-2*i/nIteration)*rand(size(population(1).centroid,1),size(population(1).centroid,2))-ones(size(population(1).centroid,1),size(population(1).centroid,2)).*(2-2*i/nIteration);
        a2 = 2*(2-2*i/nIteration)*rand(size(population(1).centroid,1),size(population(1).centroid,2))-ones(size(population(1).centroid,1),size(population(1).centroid,2)).*(2-2*i/nIteration);
        a3 = 2*(2-2*i/nIteration)*rand(size(population(1).centroid,1),size(population(1).centroid,2))-ones(size(population(1).centroid,1),size(population(1).centroid,2)).*(2-2*i/nIteration);
        d1 = abs(c1.*X1-population(j).centroid);d2 = abs(c2.*X2-population(j).centroid);d3 = abs(c3.*X3-population(j).centroid);
        Y1 = X1 - a1.*d1;Y2 = X2 - a2.*d2;Y3 = X3 - a3.*d3;
        S0 = (Y1+Y2+Y3)./3;
        population2(j).centroid = S0;
    end
    [population] = FunctionClustering2(population, population2,Y,nPop, k_optimal);
    GWOClustering(i).iteration = i;
    GWOClustering(i).centroid = population(1).centroid;
    GWOClustering(i).idx = population(1).idx;
    GWOClustering(i).fitness_value = population(1).fitness_value;
    GWOClustering(i).time = toc;
    disp(sprintf('\n GWO-Clustering (iteration = %.0f Fitness value = %.4f)',i, population(1).fitness_value));
end
end