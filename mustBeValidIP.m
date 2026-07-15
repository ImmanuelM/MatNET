function mustBeValidIP(ipaddress)

ll = length(ipaddress);
if ll ~= 4
    error('Enter valid IPv4 address');
end