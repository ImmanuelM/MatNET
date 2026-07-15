%Broadcast event function
%In this event, the packet that is broadcasted is picked up and receive
%packet events are created to all nodes that would receive the packets


function broadcast_net(event_time,packet_id,send_node)
global event_log
global event_count
global paths
global mobility_t
global nodes;
global packets

pkt = packets{packet_id};

nodes_n = size(paths,1);
id = sum(mobility_t <= event_time);    %location of time in the mobility axis
t1 = mobility_t(id);
t2 = mobility_t(id+1);

locations_1(:,:) = paths(:,id,:);
locations_2(:,:) = paths(:,id,:);
locations = (locations_1*(event_time-t1) + locations_2*(t2-event_time))/(t2-t1);  %weighted average of locations

node_id = send_node.MAC_address;                            %calculating which nodes are within the transmission radius assuming an omnidirectional antenna here
node_loc = locations(node_id,:);
dist = sqrt(sum((locations-node_loc).^2,2));
dist(node_id) = 1000000000000;
receving_nodes = dist <= send_node.Antenna_range; 

node_status = nodes.node_status;
node_cap    = nodes.Antenna_Capacity;
node_address = nodes.MAC_Address;
dest_node_id = ~node_status & receving_nodes;                           %These are the nodes in Rx and within the node's transmission radius
dest_distance = dist(dest_node_id);                                     %The distance of the destination nodes from the transmitting node used to calculate propagation delay
dest_node_address = node_address(dest_node_id);                          %The node's mac address
dest_node_cap = node_address(dest_node_id);

prop_delay = dest_distance/(3*10^8);                                %Propagation delay
trans_delay =  (packet.Size*ones(size(node_cap)))./node_cap;        %Transmission Delay
tot_delay = prop_delay + trans_delay;                               %Total Delay


%creating the received packet events
total_nodes_rcv = sum(dest_node_id);
rcv_time = event_time + tot_delay;
action = ones(total_nodes_rcv,1);                                   %for receiving packet, the event id is 1.
packet_id_array = ones(total_nodes_rcv,1)*packet_id;
event_ids = [(event_count+1):(event_count+total_nodes_rcv)];

event_log(event_ids,:) = [rcv_time(:), event_ids(:), action(:), dest_node_address(:), packet_id_array(:)];   %[time, event_id, action, node, packet_id/toggle_node_status]
event_count = event_count+total_nodes_rcv;


%Improvements needed for more accuracy: 
%The Rx status of the node should be checked throught the transmission
%interval and any change that is scheduled during the transmissison needs
%to be postponned. 

end