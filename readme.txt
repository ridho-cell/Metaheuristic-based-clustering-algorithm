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
% 1) The simulation results of the MBC algorithms (DSAClustering, WOAClustering, GWOClustering, KMAClustering, AOClustering, PSOClustering)
% 2) The simulation results of the benchmark algorithms (KmeansAlgorithm, Kmeans_QLDE)
% 3) proximity
% 4) File in '.mat' extension


Steps to run this code in MATLAB:
1. Run the 'main.m' file
2. Select the dataset to be used
3. The results obtained are presented in the Output.

Note:
- Visualizations are obtained from the proximity matrix determined based on the singular values ​​of the PCoA. Code for this section is not provided.
- To test the code, you can use the 'D4' dataset due to the low running time required to generate the object configuration.

