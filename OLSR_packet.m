classdef OLSR_packet < IP_packet
    properties
        Originator_ip uint8 {mustBeNumeric, mustBeFinite, mustBeValidIP(Originator_ip)}
        Messgae_type uint8 {mustBeNumeric, mustBeFinite, mustBeInRange(Messgae_type,[1,4])} %1-> HelloMessage 2->TC Message 3-> MID Message 4 -> HNA Message; can be an array indicating that the packet carries more messages
        VTime_a uint8 {mustBeNumeric} = 0                  %This is used to calculate the validity time for the packet's information val = C*(1+a/16)* 2^b;
        VTime_b uint8 {mustBeNumeric} = 1
        TTL uint8 {mustBeNumeric, mustBeFinite}  = 80                           %Time to Live (this is decremented until it hits one/zero, typically never reaching zero) same as RFC 3626
        Hop_count uint8 {mustBeNumeric, mustBeFinite} = 0
        Packet_Sequence uint8 {mustBeNumeric, mustBeFinite} 
        Message_length                                                          %length of each message in bytes 
    end
end