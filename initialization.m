%% initializing script %%

clear all;
close all;

%% simulate mobility 
global paths
fixed = 0;
area = 100000000;
nodes_n = 50;
vmax = 100;
fs = 10;
T = 70;
vid = 0;
model = 'Starling';
routing = 'olsr';
[paths] = generatemobility(area,nodes_n,vmax,fixed,fs,T,model,vid);
global mobility_t
mobility_t = 0: 1/fs : T-1/fs;


%% Load parameters
load('OLSR_parameters.mat');
load('network_parameters.mat');
event_log_model();  %loads event log model and initialization parameters
%% Create Nodes


%%
global time;
time = 0;
%nodes = Setup_nodes_OLSR(nodes_n,paths,mobility_t,routing);  %Here we set the node parameters such as ip address etc.

