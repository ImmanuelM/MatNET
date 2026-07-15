%send packet event function
%This function first checks if the channel is free and there is no
%collision (In this it follows the IEEE 802.11 standard) of CSMA with CD,
%Incase of collision, the sending is postponned by a random backoff timer 
%and there is no control message overhead used to inform collision. 
%If the channel is busy, the function reschedules the event to the time when
%the channel will be free again
%If the channel is free and no collision occours, it sends the packet and
%creates a receive packet event based with event time designed with
%propagation and transmission delays. 
%It also sets the status of the sending node to Tx and that the state
%change event is created for when the transmission ends
%Note RTX and CTX are not used to secure the frame transmission, which can
%be implemented later
%This also affects the sending nodes' buffer and reduces the buffer size
%of the node if the packet transmission is complete, does not wait for ACK as this is a simulation 

function [time_done, packet_length] = send_packet(event_time,send_node)
global packets
global nodes

global event_log
global event_count
    pk_buffer = nodes(send_node).Packets_buffered;
    packet_id = pk_buffer(1);
    
    pkt = packets{packet_id};                   %send the first packet
    packet_length = pkt.Size;
    destination_ip = pkt.destination_ip;
    pkt.source_ip = nodes(send_node).ipaddress;
    node_ip = [nodes.ipaddress];
    node_ip = reshape(node_ip,4,[])';
    destination_node = nodes(node_ip == destination_ip);
    destination_node_MAC = destination_node.MAC_address;
    distance = calculate_distance(send_node,destination_node_MAC,event_time);
    channel_capacity = min( [nodes(send_node).Antenna_capacity, destination_node.Antenna_capacity]);
    
    prop_delay = distance/(3*10^8);
    trans_delay = packet_length/channel_capacity;
    delay = prop_delay + trans_delay;
    time_done = event_time+delay; 
    pkt.Creation_time = [pkt.Creation_time time_done]; %This can be used to obtain statistics of when the packet was first formed and when it finally got delivered and the wait times at different hops
    nodes(send_node).Queue_length = nodes(send_node).Queue_length-1;
    
	temp = pk_buffer(2:end);
    nodes(send_node).packet_buffer = temp;
    nodes(send_node).Buffer_length = nodes(send_node).Buffer_length - pkt.Size;
    if nodes(send_node).Half_or_full_Duplex == 0
        nodes(send_node).node_status = 1;
    end
    
    
    
    packets{packet_id} = pkt;
    
    
    
    %create receive packet event   [time event_id action node packet_id/toggle_node_status]
    event_count = event_count + 1;
    event_log(event_count,:) = [event_time+delay, event_count, 1,destination_node_MAC, packet_id]; 







end