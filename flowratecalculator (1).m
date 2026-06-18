% Pipe Flow Regime Calculator
% This script calculates Reynolds number, classifies pipe flow,
% estimates friction factor, and calculates pressure drop using
% the Darcy-Weisbach equation.

rho = 1000;        % Density of water, kg/m^3
mu = 0.001;        % Dynamic viscosity of water, Pa.s
D = 0.05;          % Pipe diameter, m
L = 10;            % Pipe length, m
Q = 0.002;         % Volume flow rate, m^3/s

A = pi*(D^2)/4;    % Pipe cross-sectional area, m^2
V = Q/A;           % Average velocity, m/s
Re = (rho*V*D)/mu; % Reynolds number

if Re < 2300
    flowType = "Laminar";
elseif Re <= 4000
    flowType = "Transitional";
else
    flowType = "Turbulent";
end

if Re < 2300
    f = 64/Re;              % Laminar friction factor
else
    f = 0.3164/(Re^0.25);   % Blasius approximation for turbulent smooth pipe
end

deltaP = f*(L/D)*(rho*V^2/2); % Darcy-Weisbach pressure drop, Pa

fprintf("Average velocity: %.2f m/s\n", V)
fprintf("Reynolds number: %.0f\n", Re)
fprintf("Flow regime: %s\n", flowType)
fprintf("Friction factor: %.4f\n", f)
fprintf("Pressure drop: %.2f Pa\n", deltaP)

results = table(rho,mu,D,L,Q,V,Re,flowType,f,deltaP)

Q_values = linspace(0.0001,0.005,100);
V_values = Q_values./A;
Re_values = (rho.*V_values.*D)./mu;

figure
plot(Q_values,Re_values)
xlabel("Flow rate, Q (m^3/s)")
ylabel("Reynolds number")
title("Effect of Flow Rate on Reynolds Number")
grid on

f_values = zeros(size(Re_values));

for i = 1:length(Re_values)
    if Re_values(i) < 2300
        f_values(i) = 64/Re_values(i);
    else
        f_values(i) = 0.3164/(Re_values(i)^0.25);
    end
end

deltaP_values = f_values.*(L/D).*(rho.*V_values.^2./2);

figure
plot(Q_values,deltaP_values)
xlabel("Flow rate, Q (m^3/s)")
ylabel("Pressure drop, ΔP (Pa)")
title("Pressure Drop vs Flow Rate")
grid on