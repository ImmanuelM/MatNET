classdef IP_packet < UDP_packet 
    properties
        %lots of useful stuff are not mentioned here and
        %only the ones currently under use are mentioned.
        %Add everything that is needed for your algorithm from the
        %ipdatagram
        source_ip uint8 {mustBeNumeric, mustBeFinite, mustBeValidIP(source_ip)}            %Source ip address
        destination_ip uint8 {mustBeNumeric, mustBeFinite, mustBeValidIP(destination_ip)}  %Destination ip address; use [255 255 255 255] for broadcast
        protocol {mustBeMember(protocol,{'OLSR','OLSR_CP','Other'})} = 'OLSR';   %Type of IP protocol used , here it is OLSR or OLSR_CP
    end
end



    
                         