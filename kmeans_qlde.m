function [best_idx, best_centroids, hasil] = kmeans_qlde(X, K)
% Parameter Algoritma
pop_size = 20;      % Jumlah populasi (individu)
max_iter = 100;      % Maksimum generasi/iterasi
F = 0.8;            % Scaling Factor (Mutasi)
CR = 0.9;           % Crossover Rate

[N, D] = size(X);

% 1. Inisialisasi Populasi (Setiap individu adalah set K centroid)
% Struktur: populasi{i} adalah matriks [K x D]
population = cell(pop_size, 1);
fitness = zeros(pop_size, 1);

for i = 1:pop_size
    rand_indices = randperm(N, K);
    population{i} = X(rand_indices, :);
    fitness(i) = calculate_fitness(X, population{i});
end

empty.iteration = [];
empty.centroid= [];
empty.idx = [];
empty.fitness_value = [];
empty.time = [];
hasil = repmat(empty,max_iter,1);
% 2. Iterasi Evolusi (QLDE Logic)
for gen = 1:max_iter
    tic
    for i = 1:pop_size
        % Mutasi: Pilih 3 individu acak yang berbeda
        idxs = setdiff(1:pop_size, i);
        r = idxs(randperm(length(idxs), 3));

        % Vektor Mutan: V = Xr1 + F * (Xr2 - Xr3)
        mutant = population{r(1)} + F * (population{r(2)} - population{r(3)});

        % Crossover: Membentuk Trial Vector
        trial = population{i};
        for k = 1:K
            if rand < CR
                trial(k, :) = mutant(k, :);
            end
        end

        % Seleksi: Jika fitness trial lebih baik (kecil), gantikan
        f_trial = calculate_fitness(X, trial);
        if f_trial < fitness(i)
            population{i} = trial;
            fitness(i) = f_trial;
        end
    end

    % 3. Ambil Solusi Terbaik dan Jalankan K-means Standar (Refinement)
    [~, best_pop_idx] = min(fitness);
    initial_centroids = population{best_pop_idx};

    % Menggunakan fungsi bawaan MATLAB untuk langkah akhir
    [best_idx, best_centroids] = kmeans(X, K, 'Start', initial_centroids, 'MaxIter', 100);

    hasil(gen).iteration = gen;
    hasil(gen).centroid = best_centroids;
    hasil(gen).idx = best_idx;
    hasil(gen).fitness_value = (mean(silhouette(X,best_idx))+1)/2;
    disp(sprintf('\n K-Means QLDE (iteration = %.0f Fitness value = %.4f)',gen, hasil(gen).fitness_value));
    hasil(gen).time = toc;
end
% Plotting (Opsional)
%     figure;
%     gscatter(X(:,1), X(:,2), best_idx);
%     hold on;
%     plot(best_centroids(:,1), best_centroids(:,2), 'kx', 'MarkerSize', 15, 'LineWidth', 3);
%     title(['Hasil K-means-QLDE (K = ', num2str(K), ')']);
%     grid on;
end

% --- Fungsi Pembantu: Hitung Fitness (Inersia/SSE) ---
function sse = calculate_fitness(X, centroids)
% Menghitung jumlah kuadrat jarak titik ke centroid terdekat
distances = pdist2(X, centroids, 'euclidean');
min_dist = min(distances, [], 2);
sse = sum(min_dist.^2);
end