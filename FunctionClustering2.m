function [population] = FunctionClustering2(population, population2,Y,nPop, k_optimal)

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
    X1 = population(i).fitness_value;
    Y1 = population2(i).fitness_value;
    if X1 <= Y1
       population(i) = population2(i); 
    end
end

vector_silhouette = [ [1:1:nPop]' vertcat(population.fitness_value)];
[~,index] = sortrows(vector_silhouette,2,'descend');
population = population(index);
end