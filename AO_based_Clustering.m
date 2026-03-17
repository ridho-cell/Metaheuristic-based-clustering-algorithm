function AOClustering = AO_based_Clustering(population, Y,nPop, nIteration, k_optimal)

new_AOClustering.iteration = [];
new_AOClustering.centroid = [];
new_AOClustering.idx = [];
new_AOClustering.fitness_value = [];
new_AOClustering.time = [];
AOClustering = repmat(new_AOClustering,nIteration,1);
[population] = FunctionClustering(population,Y,nPop, k_optimal);

for i = 1:nIteration
    tic
    new_population.centroid = [];
    population2 = repmat(new_population,nPop,1);
    XM = population(1).centroid.*0;
    for j = 1:nPop
        XM = XM + population(j).centroid./nPop;
    end

    %'ini1'

    for j = 1:nPop
        j
        sigma = gamma(1+1.5)*sin(pi*1.5/2)/(gamma(2.5/2)*1.5*2^(0.25));
        levyF = 1/10*rand*sigma/rand^(1.5);
        d = repmat(1:1:size(population(1).centroid,2),size(population(1).centroid,1),1);
        G2 = 2*(1-i/nIteration);
        G1 = 2*rand-1;
        QF = i^((2*rand-1)/(i-nIteration)^2);
        theta = -0.005*d+3/2*pi;
        r = randi([1,20],size(population(1).centroid,1),size(population(1).centroid,2)) + 0.00565*d;
        x1 = r.*sin(theta);
        y1 = r.*cos(theta);
        %'ini2'

        if i <= round(2/3*nIteration) && rand <= 0.5
            S0 = population(1).centroid.*G2/2+(XM-population(1).centroid.*rand);
        elseif i <= round(2/3*nIteration) && rand > 0.5
            S0 = population(1).centroid.*levyF+(population(randperm(nPop,1)).centroid+(y1-x1).*rand);
        elseif i > round(2/3*nIteration) && rand <= 0.5
            S0 = (population(1).centroid-XM)*0.1-rand+((population(1).centroid-population(nPop).centroid).*rand+population(nPop).centroid).*0.1;
        else
            S0 = QF*population(1).centroid - G1*population(j).centroid.*rand - G2*levyF + rand.*G1;
        end
        population2(j).centroid = S0;
    end
    %'ini3'
    [population] = FunctionClustering2(population, population2,Y,nPop, k_optimal);
    AOClustering(i).iteration = i;
    AOClustering(i).centroid = population(1).centroid;
    AOClustering(i).idx = population(1).idx;
    AOClustering(i).fitness_value = population(1).fitness_value;
    AOClustering(i).time = toc;
    disp(sprintf('\n AO-Clustering (iteration = %.0f Fitness value = %.4f)',i, population(1).fitness_value))
end
end