%Net parameters format

tc = .05; %minimum time slot dutation; inherently assuming TDMA at MAC. backoff time and jitter delay are based on tc to avoid collision
Cap = 100;   %link quality in Mbps;
Range = 2000; %communication range in meters
Fading = 1;%link quality with distance eg: rayleigh fading Here we assume that the channel can be transmitted at full capacity as long as the node is within range



save('network_parameters.mat','tc','Cap','Fading','Range')
