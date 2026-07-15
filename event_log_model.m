%Event matrix format

%columns: [time event_id action node packet_id/toggle_node_status]

%action -> receive packet               (1)
%action -> transmission opportunity     (2)
%action -> broadcast packet             (3)
%action -> forward packet               (4)

%action -> toggleNodeStatus (5) for half duplex nodes togles Rx/Tx set
%packet id as 0 for Rx and 1 for Tx

%event_id -> an unique integer corresponding to an event

%packet_id -> the corresponding packet id number (cell number in packet
%cell aray) set to NaN if it is an event that does not involve a packet

function event_log_model()
global event_log
global event_count
global packet_count
event_log = [];  
event_count = 0;
packet_count = 1; %% note zero and 1 are reserved for status toggle so not used as packet id.
%form two matrices -> event log (for future events) and event history for
%completed events
end

%% Algorithm

%Nodes when created calls an initialization function that generates events
%upon creation. 
%for OLSR nodes it is hello messages first
%forms clustering next
%forms multiple paths and populates routing tables
%% User generated events (Eg: file transfer)
%These needs to be declated before the simulation is started and executed
%at the event generation time

%% Event log working:
% a while loop executes every event until there are none left in the future
% or time limit for events is reached. 