%This function is used to sense channel and note when the channel might be
%free to try again. 
%node_ip can later be used to distinguish multiple channels in a code
%revision.
function [channel_status, Wait_time] = sense_channel(node_ip, node_MAC, event_time)
    global nodes
    neighbors = find_neighbors(node_MAC, event_time);
    
    Tx_status = nodes(neighbors).node_status;                   %All nodes transmitting in the same channel
    Status_change_time = nodes(neighbors).status_change_time;   %The time till which the status remains the same

    ch_status = Status_change_time(Tx_status == 1);             %The time till which all nodes with Tx status remains in Tx
    if isempty(ch_status)
        channel_status =  0;
        Wait_time = 0;
    else
        channel_status = 1;
        Wait_time = max(ch_status);
    end
end