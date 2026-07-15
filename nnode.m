%Code By Immanuel Manohar. Contact: idmanohar@crimson.ua.edu
%Feel free to edit and use as much as needed, you can cite the arxiv file
%if needed here: 

%This is the network node object and has the following properties:
%type eg: UAV,BS, Other
%ipaddress -> the ip addresses corresponding to different interfaces of this node 
%routing_algorithm -> This defines the routing protocols this node can
%handle
%path -> This referres to the path set to be followed by the node (Generate
%and add path first (either 2D or 3D coordinates along with time stamps)
%Data -> This is a container for all forms of data based on the algoroithms
%this node is selected to handle, you can add any information pertinent to
%routing here


classdef  nnode < handle
    properties
        type {mustBeMember(type,{'UAV','BS','Other'})} = 'UAV'                     %Currently addressing only nodes that act as routers as well as data generators for all nodes. switches and others not included for now
        MAC_address {mustBeNumeric, mustBeInRange(MAC_address,[0,2048])} = randi(2048) %This is a dummy address needed to address just a few nodes hence not laid out in a proper format (increase it for larger networks)
        ipaddress uint8 {mustBeNumeric, mustBeFinite, mustBeValidIP(ipaddress)} = [192 168 0 randi(255)]          %you can define your own format along with subnet masks if needed later (might require a lot of changes)     
        path_mobility                                                         %This is a matrix with columns: [time x_coordinate y_coordinate z_coordinate(optional)] set to be defined at start of simulation as path followed. This can also be changed if needed during simulation by overwriting the paths
        Antenna_range                                                                %This is the antenna range for wireless nodes; 
        Antenna_Capacity                                                             %This is the maximum_link_capacity; For nodes with multiple interfaces eg, both a wired and wireless links,
        
        
        Half_or_full_Duplex logical {mustBeMember(Half_or_full_Duplex, [0 1])} = 0;  %This 0 for Half Duplex and 1 for full Duplex Antenna 
        node_status logical {mustBeMember(node_status, [0 1])} = 0 % 0 = Rx; 1 = Tx
        toggle_event_id {mustBeNumeric}   %This is the event id number corresponding to toggling Rx or Tx used in the event log in event based simulation
        status_change_time {mustBeNumeric}
        Backoff_timer {mustBeNumeric}
        
        
        BufferCapacity {mustBeNumeric, mustBeFinite} = 12*8*10^6;   %Buffer memory of 12MBytes in bits. This is typical in an SRAM buffer.  change if needed for using DRAM Buffer
        Packets_buffered {mustBeNumeric} = []                            %This contains packet ids stored in buffer. 
        Buffer_length {mustBeNumeric} = 0       %This details the total size of packets in buffer. 
        Queue_length {mustBeNumeric, mustBeFinite} = 0
        
        Data                   %This is used to store any miscenanous data (of any form) if needed
    end
    methods
        function a = nnode(type,physical_address,ipaddress,data)
            if nargin == 1
                if type  
                a.type = type;
                end
            elseif nargin ==0
                %do nothing creates a simple UAV node
            elseif nargin == 2
                a.type = type;
                a.MAC_address = physical_address;
            elseif nargin == 3
                a.type = type;
                a.MAC_address = physical_address;
                a.ipaddress = ipaddress;
            elseif nargin == 4
                a.type = type;
                a.MAC_address = physical_address;
                a.ipaddress = ipaddress;
                a.Data = data;
            else
                error('too many arguments');
            end
                
        end

            
        function print_specs(a)
            fprintf("Node Type: %s",a.type);
            fprintf("Node Physical_address: %d",a.physical_address);
            fprintf("Node ipaddress: %d", a.ipaddress);
            fprintf("Node Data: %s", a.Data);
        end
        function createpacket(type,data)
            switch type
                case 'data'
                    createdatapacket(data)
                case 'OLSR'
                    createOLSRpacket(data)
                otherwise
                    error('type of packet to be created is wrong')
            end
        end
        function readpacket(packet)
        end
        function forwardpacket(packet)
        end
    end
    
    
    
    
end