% Hydraulic cylinder parameters (user-defined)
clear; clc;
m   = 1000;   % mass of piston [kg]
b   = 150000;   % viscous damping [Ns/m]

F   = 0;   % external load [N]
FT  = 0;   % Coulomb friction [N]

K   = 1.4e9;   % bulk modulus [Pa]

GLb = 1e-13;   % external leakage coeff
GL  = 1e-13;   % internal leakage coeff

dA= 0.063;
Sa= pi*(1/4)*dA*dA; 

dB= 0.04;
Sb= pi*(1/4)*(dA^2-dB^2); 

v=0.001;
QA=Sa*v;

xmax  = 0.4;   % initial displacement

VA0 = 0.0001;   
VB0 = 0.0001;   

Tsv=2e-3;
Esv=0.9;
Ksv=0.1; % 1/V
B=5.3452e-7;

P0=16e6;
Pt=0;
