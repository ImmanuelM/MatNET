classdef UDP_packet < handle
    properties
        Source_port {mustBeNumeric}
        Destination_port {mustBeNumeric}
        Size {mustBeNumeric}
        Data
        Creation_time  {mustbeNumeric}
    end
end