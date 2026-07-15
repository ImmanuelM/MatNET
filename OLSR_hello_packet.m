classdef OLSR_hello_packet < OLSR_packet
    properties
        Htime
        Willingness
        
    end
    methods
        function a = OLSR_hello_packet(node)
            load('OLSR_parameters.mat','HELLO_INTERVAL');
            a.Message_Type = 1;
                if nargin == 1
                    load('OLSR_Parameters.mat','HELLO_INTERVAL')
                    a.Originator_ip = node.ipaddress;
                    a.TTL = 2;
                    a.Vtime_a = 10;
                    a.Vtime_b = 10;
                    a.Htime = HELLO_INTERVAL;
                    a.Willingness = node.Willingness;
                    a.Data = node.Link_set;
                end
        end
    end
    
    
    
    
    
end