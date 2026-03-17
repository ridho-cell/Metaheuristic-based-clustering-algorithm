function WOAClustering = WOA_based_Clustering(population, Y,nPop, nIteration, k_optimal)

new_WOAClustering.iteration = [];
new_WOAClustering.centroid = [];
new_WOAClustering.idx = [];
new_WOAClustering.fitness_value = [];
new_WOAClustering.time = [];
WOAClustering = repmat(new_WOAClustering,nIteration,1);
[population] = FunctionClustering(population,Y,nPop, k_optimal);
for i = 1:nIteration
    tic
    new_population.centroid = [];
    population2 = repmat(new_population,nPop,1);
    for j = 1:nPop
        r = rand(size(population(1).centroid,1),size(population(1).centroid,2));
        a = 2*(2-2*i/nIteration)*r - (2-2*i/nIteration)*ones(size(population(1).centroid,1),size(population(1).centroid,2));
        c = 2*r;
        if rand < 0.5 && det(a'*a)>= -1
            X = population(randperm(nPop,1)).centroid;
            d = abs(c.*X-population(j).centroid);
            S0 = X - a.*d;
        elseif rand < 0.5 && det(a'*a) < 1
            X = population(1).centroid;
            d = abs(c.*X-population(j).centroid);
            S0 = X - a.*d;
        else
            l = 2*rand-1;
            X = population(1).centroid;
            d = abs(c.*X-population(j).centroid);
            S0 = d.*exp(l).*cos(2*pi*l)+X;
        end
        population2(j).centroid = S0;
    end
    [population] = FunctionClustering2(population, population2,Y,nPop, k_optimal);
    WOAClustering(i).iteration = i;
    WOAClustering(i).centroid = population(1).centroid;
    WOAClustering(i).idx = population(1).idx;
    WOAClustering(i).fitness_value = population(1).fitness_value;
    WOAClustering(i).time = toc;
    disp(sprintf('\n WOA-Clustering (iteration = %.0f Fitness value = %.4f)',i, population(1).fitness_value));
end
end