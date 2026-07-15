classdef (abstract) nnode < handle
    properties
        type
        physical_address {mustBeNumeric}
        ipaddress {mustBeNumeric}
        Data
    end
    methods
        function a = nnode(type,physical_address,ipaddress,data)
            if nargin == 1
                if type 
                a.type = type;
                a
                
        end
end