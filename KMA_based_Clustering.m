function KMAClustering = KMA_based_Clustering(population, Y,nPop, nIteration, k_optimal)

new_KMAClustering.iteration = [];
new_KMAClustering.centroid = [];
new_KMAClustering.idx = [];
new_KMAClustering.fitness_value = [];
new_KMAClustering.time = [];
KMAClustering = repmat(new_KMAClustering,nIteration,1);
for i = 1:nIteration
    nPop = length(population);
    [population] = FunctionClustering(population,Y,nPop, k_optimal);
    tic
    new_population.centroid = [];
    population2 = repmat(new_population,nPop,1);
    index = 1; %index population
    BM = population(1:1:round(nPop/2));
    FM = population(length(BM)+1);
    SM = population(length(BM)+2:1:nPop);
    RateMoving = 0.5;

    %Big Males (BM)
    for i1 = 1:length(BM)
        S0 = BM(i1).centroid;
        for j1 = 1:length(BM)
            if i1~=j1
                if BM(j1).fitness_value > BM(i1).fitness_value || rand < 0.5
                    w = rand*(BM(j1).centroid - BM(i1).centroid);
                else
                    w = rand*(BM(i1).centroid - BM(j1).centroid);
                end
                S0 = S0 + w;
            end
        end
        population2(index).centroid = S0;
        index = index + 1;
    end

    %Females (FM)
    for i1 = 1:length(FM)
        if rand > 0.5
            r = rand;
            Child1 = r*(BM(1).centroid) + (1-r)*(FM(i1).centroid);
            Child2 = (1-r)*(BM(1).centroid) + r*(FM(i1).centroid);
            FChild1 = FormulaFitnessPersonal(Child1,Y, k_optimal);
            FChild2 = FormulaFitnessPersonal(Child2,Y, k_optimal);
            if FChild1 >= FChild2
                S0 = Child1;
            else
                S0 = Child2;
            end
            population2(index).centroid = S0;
            index = index + 1;
        else
            S0 = FM(i1).centroid + (2*rand-1)*0.1*(population(1).centroid-population(nPop).centroid);
        end
        population2(index).centroid = S0;
        index = index + 1;
    end

    %Small male
    for j1 = 1:length(SM)
        S0 = SM(j1).centroid;
        for i1 = 1: length(BM)
            if rand < RateMoving
                w = rand(size(population(1).centroid,1),size(population(1).centroid,2)).*(SM(1).centroid - BM(1).centroid);
            end
            S0 = S0 + w;
        end
        population2(index).centroid = S0;
        index = index + 1;
    end

    [population] = FunctionClustering2(population, population2,Y,nPop, k_optimal);
    KMAClustering(i).iteration = i;
    KMAClustering(i).centroid = population(1).centroid;
    KMAClustering(i).idx = population(1).idx;
    KMAClustering(i).fitness_value = population(1).fitness_value;

    if i >= 3 && length(population) >= 3
        fitness3 = KMAClustering(i).fitness_value;
        fitness2 = KMAClustering(i-1).fitness_value;
        fitness1 = KMAClustering(i-2).fitness_value;
        if fitness3 == fitness2 && fitness2 == fitness1
            population(nPop+1).centroid = Y(randperm(size(Y,1),k_optimal),:);
        elseif fitness3 > fitness2 && fitness2 > fitness1
            population(randperm(nPop,1)) = [];
        end
    end

    KMAClustering(i).time = toc;
    disp(sprintf('\n KMA-Clustering (iteration = %.0f Fitness value = %.4f)',i, KMAClustering(i).fitness_value))
    clc
end
end

% Calculate Fitness value for each individual
function FChild = FormulaFitnessPersonal(Child,Y, k_optimal)
idx = [];
silhouette_score = [];
for j = 1:size(Y,1)
    distance_to_centroid = [];
    for k = 1:k_optimal
        distance_to_centroid = [distance_to_centroid;pdist([Y(j,:);Child(k,:)])];
    end
    [~,position] = min(distance_to_centroid);
    idx = [idx;position];
end
FChild = (mean(silhouette(Y,idx))+1)/2;
end