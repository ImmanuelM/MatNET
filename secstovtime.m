function [a,b] = secstovtime(secs,C)
%b can have max value 16
%a can have max value 16

if nargin == 1
    C = 1/16;
end

a = secs/C
secs =  C*(1+a/16)* 2^(b);
 