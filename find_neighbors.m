%This function helps identify the nieghbours from the nodes set to detect
%all the nodes in sharred channel

function neighbors = find_neighbors(node_MAC,event_time)

global nodes
global paths
global mobility_t

id = sum(mobility_t <= event_time); %location of time in the mobility axis
t1 = mobility_t(id);
t2 = mobility_t(id+1);

send_node = nodes(node_MAC);

locations_1(:,:) = paths(:,id,:);
locations_2(:,:) = paths(:,id,:);
locations = (locations_1*(event_time-t1) + locations_2*(t2-event_time))/(t2-t1);  %weighted average of locations

node_id = send_node.MAC_address;                            %calculating which nodes are within the transmission radius assuming an omnidirectional antenna here
node_loc = locations(node_id,:);
dist = sqrt(sum((locations-node_loc).^2,2));
dist(node_id) = 1000000000000;
neighbors = dist <= send_node.Antenna_range; 




end