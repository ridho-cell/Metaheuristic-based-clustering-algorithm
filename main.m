%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       Algorithm  = Metaheuristic-optimized clustering algorithm        %
%       Author     = 1. Ridho Ananda                                     %
%                    2. Samuel Sinaga                                    %
%                    3. Budi Pratikno                                    %
%                    4. Nur Afrina Huda Zulkainain                       %
%                    4. Tri A. Sundara                                   %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Input: DataUsed  

% Output : 
% The simulation results of the MBC algorithms (DSAClustering, WOAClustering, GWOClustering, KMAClustering, AOClustering, PSOClustering)
% The simulation results of the benchmark algorithms (KmeansAlgorithm, Kmeans_QLDE)
% proximity
% File in '.mat' extension

DataUsed = input(['Select the dataset below: \n' ...
'(1) D1 -> Predict Customer Purchase Behavior \n' ...
'(2) D2 -> The Ship Performance \n' ...
'(3) D3 -> Shop Customer Data \n' ...
'(4) D4 -> MSME of Bintang Sepatu Purwokerto \n \n Selected dataset:']);

[DSAClustering, WOAClustering, GWOClustering, KMAClustering, AOClustering, PSOClustering, KmeansAlgorithm, Kmeans_QLDE, proximity] = MBCAlgorithm(DataUsed);