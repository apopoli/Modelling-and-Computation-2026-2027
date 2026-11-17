function [int] = int_gauss(f,a,b,ng)
%INT_GAUSS Summary of this function goes here
%   Detailed explanation goes here

% for ng = 1

switch (ng)
    case 1
        w = 2; % weight
        tau = 0; % evaluation point
    case 2
        w = [1 1];
        tau = [-1/sqrt(3) 1/sqrt(3)];
    case 3
        w = [5/9 8/9 5/9];
        tau = [-sqrt(3/5) 0 sqrt(3/5)];
end

% linear transformation from [a,b] -> [-1,1]
m = (b-a)/2;
q = (a+b)/2;

int = m*sum(w.*f(m*tau+q));

end