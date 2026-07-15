function sendOLSRhello(a,t)
global event_log;
global event_count;
global packet_count;
global packets;
load net_parameters;
load OLSR_parameters;
jitter = rand()*HELLO_INTERVAL/4;
event_count = event_count+1;
event_id = event_count;  %create new event_id

packet_count = packet_count+1;
packets{packet_count} = OLSR_hello_packet(a);         %create OLSR Hello Packet


event_log(event_id,1) = t+rand(); %set event time
event_log(event_id,2) = event_id; %set event id 
event_log(event_id,3) = 2;        %set to broadcast event
event_log(event_id,4) = a.MAC_address;  %sender node
event_log(event_id,5) = packet_count;  %Packet to be sent



end