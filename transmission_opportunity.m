%function to call on for transmission opportunity for a node

function transmission_opportunity(send_node,event_time)

    global nodes
    global event_log
    MAC_frame = 7991 * 8*8; %bits __This is the MAC Framelength used (IEEE 802.11ac)
    [channel_status, Wait_time] = sense_channel(nodes(send_node).ipaddress, nodes(send_node).MAC_address, event_time);
    if channel_status == 0
        sent_length = 0;
        trans_time = 0;
        while ((sent_length<= MAC_frame)&& (nodes(send_node).Queue_length > 0))
            [time_done,packet_length] = send_packet(event_time+trans_time,packet_id,send_node);
            trans_time = trans_time+time_done;
            sent_length = sent_length+packet_length;
            event_id =  nodes(send_node).toggle_event_id;
            event_log((event_log(:,2) == event_id),1) = time_done;          %  [time event_id action node packet_id/toggle_node_status]
            
        end

    else
       event_id =  nodes(send_node).toggle_event_id;
       
       event_log((event_log(:,2) == event_id),1) = Wait_time;          %  [time event_id action node packet_id/toggle_node_status]

       
        
    end
end
    