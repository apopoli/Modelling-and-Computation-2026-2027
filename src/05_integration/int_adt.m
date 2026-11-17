function [int] = int_adt(f,a,b,ng,tol)

I_coarse = int_gauss(f,a,b,ng);

mp = (a+b)/2; % midpoint of input interval
I_L = int_gauss(f,a,mp,ng); % sub-integral of left part of input interval
I_R = int_gauss(f,mp,b,ng); % sub-integral of right part of input interval
I_fine = I_L + I_R;

err = abs(I_fine-I_coarse);

if err < tol % difference between I_fine and I_coarse is small
    int = I_fine; % accept I_fine as result of integration
else
    % call father program from the beginning on left half-domain
    [I_L] = int_adt(f,a,mp,ng,tol);
    % ...same for right half-domain
    [I_R] = int_adt(f,mp,b,ng,tol);

    int = I_L + I_R;
end