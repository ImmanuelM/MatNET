function paths = brownianswarm(boundary_box,nodes_n,vmax,fs,T)

% area = 1000000;
% nodes_n = 50;
% vmax = 30;
% fs = 10;
% T = 20;
% vid = 1;
% sl = sqrt(area);            %side_length
% boundary_box = [0 0; 0 sl; sl, sl; sl, 0];


%%

t = 0: 1/fs : T-1/fs; %Creating the time axis for simulation
%determiniong the boundaries of the bounding box
ax = min(boundary_box(:,1));
bx = max(boundary_box(:,1));
ay = min(boundary_box(:,2));
by = max(boundary_box(:,2));

starting_pos = [(ax +.1*bx+ 0.8*(bx-ax).*rand(nodes_n,1)),(ay +0.1*by+ 0.8*(by-ay).*rand(nodes_n,1))];  % uniformly distributing the nodes inside the bounding box

bias = randn(size(starting_pos));   %initializing initial velocity vector directions

mag = sqrt(sum(bias.^2,2));
bias = diag(1./mag)*bias;   %normalizing the velocity to unity

paths = zeros(nodes_n,length(t),2);
paths_estimate = zeros(nodes_n,2);
curr_pos = paths_estimate;
paths(:,1,:) = starting_pos(:,:);

for ll = 2 : length(t)
    per = ll/length(t);
    fprintf('Completed: %0.1f, per\n', per);
    bias2 = randn(size(starting_pos));   %initializing initial velocity vector directions
    mag2 = sqrt(sum(bias2.^2,2));
    bias2 = diag(mag2)*bias2;
    vel_now = 0.9*bias+0.1*bias2;
    curr_pos(:,:) = paths(:,ll-1,:);
    paths_estimate(:,:) = curr_pos+vel_now*(vmax/fs);
    
    
    ob_xmin = paths_estimate(:,1) <= ax;   %left wall
    ob_xmax = paths_estimate(:,1) >= bx;  %right wall
    ob_ymin = paths_estimate(:,2) <= ay;  %bottom wall
    ob_ymax = paths_estimate(:,2) >= by;  %top wall
    ob = (ob_xmin | ob_xmax) | (ob_ymin | ob_ymax); %nodes that went out of bounds;
    
    weight = 0.1;
    count = 0;
   

    while (sum(ob) ~= 0)
        
        %reflect the position at the wall hits
        vel_now(ob_xmin,1) = -(weight^count)*vel_now(ob_xmin,1);
        bias(ob_xmin,1) = -(weight^count)*bias(ob_xmin,1);
        
        vel_now(ob_xmax,1) = -(weight^count)*vel_now(ob_xmax,1);
        bias(ob_xmax,1) = -(weight^count)*bias(ob_xmax,1);
        
        vel_now(ob_ymin,2) = -(weight^count)*vel_now(ob_ymin,2);        
        bias(ob_ymin,2) = -(weight^count)*bias(ob_ymin,2);
        
        vel_now(ob_ymax,2) = -(weight^count)*vel_now(ob_ymax,2);
        bias(ob_ymax,2) = -(weight^count)*bias(ob_ymax,2);
        
        paths_estimate(:,:) = curr_pos+vel_now*(vmax/fs);
        
         
        
        %re_estimate out of bounds
        ob_xmin = paths_estimate(:,1) <= ax;   %left wall
        ob_xmax = paths_estimate(:,1) >= bx;  %right wall
        ob_ymin = paths_estimate(:,2) <= ay;  %bottom wall
        ob_ymax = paths_estimate(:,2) >= by;  %top wall
        ob = (ob_xmin | ob_xmax) | (ob_ymin | ob_ymax) ;%nodes that went out of bounds;

    end
    
    paths(:,ll,:) = paths_estimate(:,:);
    
end