function KmeansAlgorithm = KmeansProcess(Y, nIteration, k_optimal)

new_KmeansAlgorithm.centroid = [];
new_KmeansAlgorithm.idx = [];
new_KmeansAlgorithm.valSilhouette = [];
new_KmeansAlgorithm.time = [];
KmeansAlgorithm = repmat(new_KmeansAlgorithm,nIteration,1);
for i = 1:nIteration
    tic
    idx = kmeans(Y,k_optimal);
    silhouette_score = (mean(silhouette(Y,idx))+1)/2;

    X = [];
    for j = 1:k_optimal
        index = find(idx == j);
        if length(index)==1
            X = [X;Y(index,:)];
        else
            X = [X;mean(Y(index,:))];
        end
    end

    KmeansAlgorithm(i).centroid = X;
    KmeansAlgorithm(i).idx = idx;
    KmeansAlgorithm(i).valSilhouette = silhouette_score;
    KmeansAlgorithm(i).time = toc;
    disp(sprintf('\n K-means algorithm (iteration = %.0f Fitness value = %.4f)',i, silhouette_score));
end
end