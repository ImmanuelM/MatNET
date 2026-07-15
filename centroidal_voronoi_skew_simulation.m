%simulating controidal voronoi
clear all;
close all;
clc;


nnodes = 50;

node_locs = rand(nnodes,2);
node_locs(floor(nnodes/3):floor(nnodes/2)-1,:) = node_locs(floor(nnodes/3):floor(nnodes/2)-1,:) + 2;
node_locs(floor(nnodes/2):end,:) = node_locs(floor(nnodes/2):end,:) +[0 2];
%%
k = 3; %pick k  random nodes for cluster heads;

idx = randperm(nnodes,k);

cluster_heads = node_locs(idx,:);

total_iter = 6;
for iter = 1 : total_iter
    %assigning clusters
    node_dist = zeros(nnodes,k);
    for ll = 1 : k
        temp = node_locs - ones(size(node_locs))*diag(cluster_heads(ll,:));
        node_dist(:,ll) = sqrt(sum(temp.^2,2));
    end
    [~,cluster_assign] = min(node_dist,[],2);
    scatter(node_locs(:,1),node_locs(:,2),70,cluster_assign,'filled');
    hold
    voronoi(cluster_heads(:,1),cluster_heads(:,2));
    hold
    pause(0.5)
    %changing the cluster head
    for ll = 1 : k
        cluster_nodes = node_locs(cluster_assign == ll, :);
        cluster_centroid = mean(cluster_nodes);
        dist = sqrt(sum((cluster_nodes - ones(size(cluster_nodes))*diag(cluster_centroid)).^2,2));
        [~,new_id] = min(dist);
        cluster_heads(ll,:) = cluster_nodes(new_id,:);
    end
end
%%
 