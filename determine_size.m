%The Data is 

function sz = determine_size(Data)

fmt = class(Data);

len = length(Data(:));


switch fmt
    case 'double'
        sz = len*32;
        
    case 'uint8'
        sz = len*8;
    case 'uint16'
        sz = len*16;
    otherwise
        sz = len*16;
        
end


end