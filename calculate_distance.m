%calculates distance between two nodes
%does not account for distance change during transmission

function [distance] = calculate_distance(send_node,destination_node,event_time)

global mobility_t
global paths


id = sum(mobility_t <= event_time); %location of time in the mobility axis
t1 = mobility_t(id);
t2 = mobility_t(id+1);

locations_1(:,:) = paths(:,id,:);
locations_2(:,:) = paths(:,id,:);
locations = (locations_1*(event_time-t1) + locations_2*(t2-event_time))/(t2-t1);  %weighted average of locations

send_node_loc = locations(send_node,:);
destination_node_loc = locations(destination_node,:);

distance = sqrt(sum((send_node_loc - destination_node_loc).^2));

end