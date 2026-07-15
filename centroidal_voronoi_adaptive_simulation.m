%simulating controidal voronoi
clear all;
close all;
clc;


nnodes = 100;

node_locs = rand(nnodes,2);
node_locs(floor(nnodes/3):floor(nnodes/2)-1,:) = node_locs(floor(nnodes/3):floor(nnodes/2)-1,:) + 2;
node_locs(floor(nnodes/2):end,:) = node_locs(floor(nnodes/2):end,:) +[0 2];
node_locs = [node_locs; (rand(15,2)+[2,0])];
node_locs = node_locs*100;

nnodes = length(node_locs);
%%
k = 3; %pick k  random nodes for cluster heads;

idx = randperm(nnodes,k);

cluster_heads = node_locs(idx,:);
cluster_var = zeros(k,2);
cluster_count = zeros(k,1); 
cluster_maxdist = zeros(k,1);
cluster_node_maxdist = zeros(k,2);
total_iter = 7;
for iter = 1 : total_iter
    %assigning clusters
    cluster_var = zeros(k,2);
    cluster_count = zeros(k,1);
    cluster_maxdist = zeros(k,1);
    cluster_node_maxdist = zeros(k,2);
    node_dist = zeros(nnodes,k);
    for ll = 1 : k
        temp = node_locs - ones(size(node_locs))*diag(cluster_heads(ll,:));
        node_dist(:,ll) = sqrt(sum(temp.^2,2));
    end
    [~,cluster_assign] = min(node_dist,[],2);

    %changing the cluster head
    for ll = 1 : k
        cluster_nodes = node_locs(cluster_assign == ll, :);
        cluster_count(ll) = length(cluster_nodes);
        cluster_centroid = mean(cluster_nodes);
        cluster_var(ll) = max(var(cluster_nodes));
        dist = sqrt(sum((cluster_nodes - ones(size(cluster_nodes))*diag(cluster_centroid)).^2,2));
        [cluster_maxdist(ll),id2] = max(dist);
        cluster_node_maxdist(ll,:) = cluster_nodes(id2,:);
        
        [~,new_id] = min(dist);
        cluster_heads(ll,:) = cluster_nodes(new_id,:);
    end
    
    figure()
    scatter(node_locs(:,1),node_locs(:,2),100,cluster_assign,'filled','MarkerEdgeColor',[0 0 0]);
    hold
    voronoi(cluster_heads(:,1),cluster_heads(:,2));
    A = delaunay(cluster_heads(:,1),cluster_heads(:,2));
    triplot(A,cluster_heads(:,1),cluster_heads(:,2));
    hold
    grid on
    pause(0.5)
    
    
    %% cluster analysis 
    cluster_distance = squareform(pdist(cluster_heads))+100000*eye(k);
    threshold1 = nnodes/2;
    threshold2 = 45;
    threshold3 = 3*(100*sqrt(0.08));
    
    cluster_heads_new = cluster_heads;
    k_new = k;
    for ll = 1 : k
        flag = 0;
        % combining clusters
        %if clusters are close, their variance is small, and number of nodes
        %are few, combine.
        %abs(sqrt(cluster_var(ll)) - min(cluster_distance(ll,:)))
        [min_val,id_min]=min(cluster_distance(ll,:));
        if (abs(sqrt(cluster_var(ll)) - min_val)<threshold2)
            k_new = length(cluster_heads_new);
            cluster_distance(ll,id_min) = 100000;
            cluster_distance(id_min,ll) = 100000;
            temp = (1 : k_new) ~= ll; 
            cluster_heads_new = cluster_heads_new(temp,:);
            cluster_count(ll) = 0;
            cluster_var(ll) = 0;
            cluster_maxdist(ll) = 0;
            %length(cluster_heads)
            %k = k-1;
            %cluster_distance = squareform(pdist(cluster_heads))+100000*eye(k);
            flag = 1;
            
        end
    
    

        % adding clusters
        %if variance is high, add cluster
        if (flag == 0) && (cluster_maxdist(ll) > threshold3) 
            disp('here')
            cluster_heads_new(end+1,:) = cluster_node_maxdist(ll,:); 
            %add_k = add_k+1;
        end
        

    
    end
    cluster_heads = cluster_heads_new;
    k = length(cluster_heads);
    
    
end
%%
 