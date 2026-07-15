%converts validity time from a,b to 

function secs = vtimetosecs(a,b,C)

if nargin == 2
    C = 1/16;
end
secs =  C*(1+a/16)* 2^(b);