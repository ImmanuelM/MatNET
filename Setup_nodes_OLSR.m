function nodes = Setup_nodes_OLSR(nodes_n,paths,time)
global event_log
global event_count
global time
len1 = size(paths,2);
range = 2000;

for ll = 1 : nodes_n
   count = 1;
   nodes(ll) = nnode_OLSR();
   nodes(ll).ipaddress = [192 168 0 ll];
   nodes(ll).MAC_address = ll;                  %we are going to use this equivalence with ip to use in send_packet to simplify finding the destination node.
   temp(:,:) = paths(ll,:,:);   
   nodes(ll).path_mobility = [time(:) temp];
   nodes(ll).Antenna_range = range;
   nodes(ll).Antenna_Capacity = 100*10^6; bps
   event_count = event_count+1;
   nodes(ll).toggle_event_id = event_count;
   event_log(event_count,:) = [time+100000 event_count 5 ll 1];%[time event_id action node packet_id]
   
end




return