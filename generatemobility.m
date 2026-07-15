
function path = generatemobility(area,nodes_n,vmax,fixed,fs,T,model,vid)
% close all;
% clc;
% clear all;
% 
% area = 100000000;
% nodes_n = 50;
% vmax = 100;
% fs = 10;
% T = 3000;
% vid = 1;
% model = 'Starling';
 
 
 sl = sqrt(area);            %side_length
 boundary_box = [0 0; 0 sl; sl, sl; sl, 0];

switch model
    case 'Brownian'
        path = brownianswarm(boundary_box,nodes_n,vmax,fs,T);
    case 'Brownian_NC'
        path = brownianswarm_nocollision(boundary_box,nodes_n,vmax,fs,T);
    case 'Starling'
        path = Swarming_nocollision(boundary_box,nodes_n,vmax,fs,T);
    otherwise
        error('mobility model not found')
end

if vid == 1
    %str = sprintf('
    vid = VideoWriter('trial.avi');
    vid.FrameRate = 15; 
    open(vid)
    t = 0 : 1/fs : (T-1/fs);
    for kk = 1 :10: length(t)

        figure(1);
        scatter(path(:,kk,1),path(:,kk,2),150,'MarkerEdgeColor',[0 .5 .5],...
              'MarkerFaceColor',[0 .7 .7],'LineWidth',1.5);
        grid on;

       line([boundary_box(:,1);0],[boundary_box(:,2);0],'linewidth',2);
        
       fr = getframe(gcf);
       writeVideo(vid,fr);
       pause(0.1)
        
    end
    close (vid)
end