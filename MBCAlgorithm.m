function [DSAClustering, WOAClustering, GWOClustering, KMAClustering, AOClustering, PSOClustering, KmeansAlgorithm, Kmeans_QLDE, proximity] = MBCAlgorithm(DataUsed)
nameData = sprintf('dataset%.0f.csv',DataUsed);
DescriptionData = sprintf('dataset%.0fDescription.csv',DataUsed);
dataset_used = readtable(nameData,'Delimiter',','); dataset_used = table2struct(dataset_used);
dataset_des = readtable(DescriptionData,'Delimiter',','); dataset_des = table2struct(dataset_des);
data = dataset_des;
n = size(data,1);
DataCategory = [];
DataNumeric = [];
CategoricType = [];
for j = 1:n
    data(j).ID = ['x' num2str(j)];
    TypeData = dataset_des(j).Information;
    if strcmp(TypeData, 'Numeric')
        eval(['x = vertcat(dataset_used.x',int2str(j),');'])
        DataNumeric = [DataNumeric x];
    elseif strcmp(TypeData, 'Nominal')
        CategoricType = [CategoricType;1];
        eval(['x = vertcat(dataset_used.x',int2str(j),');'])
        DataCategory = [DataCategory x];
    elseif strcmp(TypeData, 'Ordinal')
        CategoricType = [CategoricType;2];
        eval(['x = vertcat(dataset_used.x',int2str(j),');'])
        DataCategory = [DataCategory x];
    end
end
dataset_des = data;
objects = size(DataNumeric,1);
proximity = zeros(objects,objects);
DNumeric = (DataNumeric - min(DataNumeric))./(max(DataNumeric) - min(DataNumeric));
DCategoric = DataCategory;
TypeDCategoric = CategoricType;
for i1 = 1:(objects-1)
    for i2 = i1+1:objects
        dissimilarity = 0;
        for j = 1:length(TypeDCategoric)
            if DCategoric(i1,j) ~= DCategoric(i2,j)
                dissimilarity = dissimilarity + 1/size(DCategoric,2);
            end
        end
        proximity(i1,i2) = sqrt((DNumeric(i1,1)-DNumeric(i2,1))^2 + (DNumeric(i1,2)-DNumeric(i2,2))^2)./size(DNumeric,2) + dissimilarity./size(DCategoric,2);
        proximity(i2,i1) = proximity(i1,i2);
    end
end
dissimilarities = [];
for i = 1:size(proximity,1)-1
    for j = i+1:size(proximity,1)
        dissimilarities = [dissimilarities proximity(i,j)];
    end
end

for dimension = 2:7
    [Y,stress] = mdscale(dissimilarities,dimension,Criterion="metricsstress");
    if stress < 0.1
        break
    end
end

evaluation = evalclusters(Y,"kmeans","silhouette","KList",1:6);
[maxValue, idx] = max(evaluation.CriterionValues);
k_optimal = idx;
preprocessing.PCAStressValue = stress;
preprocessing.nOptimal = k_optimal;
preprocessing.SilhouetteNOptimal = maxValue;
preprocessing.Y = Y;

nPop = input(['\n The number of population = ']);
nIteration = input(['\n The number of iteration = ']);
Y = preprocessing.Y;
preprocessing.nOptimal = 4;

%Determine the initial centroid randomly (population)
new_population.centroid = [];
population = repmat(new_population,nPop,1);
for i = 1:nPop
    position = randperm(size(Y,1),k_optimal); %4 is the k-optimal clusters obtained by elbow criterion
    centroid = Y(position,:);
    population(i).centroid =centroid;
end
DSAClustering = DSA_based_Clustering(population, Y,nPop, nIteration, k_optimal);
WOAClustering = WOA_based_Clustering(population, Y,nPop, nIteration, k_optimal);
GWOClustering = GWO_based_Clustering(population, Y,nPop, nIteration, k_optimal);
KMAClustering = KMA_based_Clustering(population, Y,nPop, nIteration, k_optimal);
AOClustering = AO_based_Clustering(population, Y,nPop, nIteration, k_optimal);
PSOClustering = PSO_based_Clustering(population, Y,nPop, nIteration, k_optimal);
KmeansAlgorithm = KmeansProcess(Y, nIteration, k_optimal);
[~, ~, Kmeans_QLDE] = kmeans_qlde(Y, k_optimal);

t = datetime('today','InputFormat','yyyy-MM-dd');
caption = sprintf('Simulation results %s Dataset %.0f.mat',string(t),DataUsed);
save(caption,'DSAClustering','WOAClustering','GWOClustering','KMAClustering','AOClustering','PSOClustering','KmeansAlgorithm','Kmeans_QLDE')
end