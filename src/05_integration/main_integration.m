clear variables
clc 

% Analytical function, as a reference
% f(x) = x^2 + 3*x
% goal: integral from 2 to 4 of f(x)

int_f_exact = @(x) x.^3/3 + 3*x.^2/2;
fprintf('Exact solution is %.15g \n',int_f_exact(4)-int_f_exact(2))

% write function to perform gauss integration on integrand function
a = 2;
b = 4;
f = @(x) x.^2 + 3*x;
ng = 3;

[int] = int_gauss(f,a,b,ng);
fprintf('Gauss integral for ng = %i is %.15g \n\n',ng,int);

% harder function!
% f(x) = exp(x)
% goal: integral from 0 to 10 of f(x)

a = 0;
b = 10;
f = @(x) exp(x);
int_f_exact = @(x) exp(x);

fprintf('Exact solution is %.15g \n',int_f_exact(b)-int_f_exact(a))

ng = 1;
fprintf('Gauss integral for ng = %i is %.15g \n',ng,int_gauss(f,a,b,ng));

ng = 2;
fprintf('Gauss integral for ng = %i is %.15g \n',ng,int_gauss(f,a,b,ng));

ng = 3;
fprintf('Gauss integral for ng = %i is %.15g \n',ng,int_gauss(f,a,b,ng));

% adaptive integration technique
ng = 3;
tol = 1e-6;
fprintf('Adaptive Gauss integral for ng = %i and tol = %g is %.15g \n',...
    ng,tol,int_adt(f,a,b,ng,tol));

% track the processes!
proc = -1; % initial process
[int,proc] = int_adt_diagnostics(f,a,b,ng,tol,proc);