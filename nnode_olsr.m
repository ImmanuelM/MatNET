classdef  nnode_olsr < nnode
    properties
        Topology_info              %This contains topology Information (T_dest_addr, T_last_addr, T_seq, T_time)
        nieghbor_set               %This contains information about neighbors (N_neighbor_main_addr, N_status, N_willingness)
        twohop_neighbor_set        %This contains the two hop neighbors (N_neighbor_main_addr,  N_2hop_addr, N_time)
        MPR_set                    %Selected MPRs
        MPR_Selector_Set           %Nodes for which this node is a MPR
        Link_set                   %This contains a record of link Tuples (Link_Status, Neighbor_type, L_local_iface_addr, L_neighbor_iface_addr, L_SYM_time, L_ASYM_time, L_time)
        MIA_Base                   %this contains the Multiple Interfaces in the Network in the format [I_iface_addr, I_main_addr, I_time]
        Willingness  = 3               %This indicates the willingness of the node to act as a MPR 3- default 
        C = 1/16;           %This is a constant used for calculation of validity times in seconds
    end
    methods
        function a = nnode_olsr()

            
        end
        
        function a = receivepkt(pkt)
            val = a.C*(1+pkt.VTime_a/16)* 2^(pkt.VTime_b); %validity time 
        end
        
        function createpackets(from_node,Data,to_node)
            global packets
            global packet_count
            
            sz = determine_size(Data);
            packet_count = packet_count+1;
            pkt = OLSR_packet();
            pkt.originator_ip = from_node.ipaddress;
            pkt.destination_ip = to_node.ipaddress;
            
            packets{packet_count} = pkt;
            
            
            
        end
    end
    
    
    
    
    
    
    
    
end