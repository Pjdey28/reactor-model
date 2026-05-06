function [t, y] = reactor(tspan, y0, h)

t = tspan(1):h:tspan(2);
y = zeros(length(t),2);

y(1,:) = y0;

% Parameters
k0 = 1e6;
E = 50000;
R = 8.314;
rho = 1000;
Cp = 4.18;
V = 1;
Tc = 300;
deltaH = -150000;
UA = 180;
for i = 1:length(t)-1
    
    CA = y(i,1);
    T  = y(i,2);
    
    k = k0 * exp(-E/(R*T));
    
    f = @(CA,T) [-k*CA;
                 (-deltaH*k*CA)/(rho*Cp)+ (UA*(Tc - T))/(rho*Cp*V)];
    
    % RK4 steps
    k1 = f(CA, T);
    k2 = f(CA + h*k1(1)/2, T + h*k1(2)/2);
    k3 = f(CA + h*k2(1)/2, T + h*k2(2)/2);
    k4 = f(CA + h*k3(1),   T + h*k3(2));
    
    y(i+1,:) = y(i,:) + (h/6)*(k1 + 2*k2 + 2*k3 + k4)';
    
end

end

clc; clear;

% Initial conditions
CA0 = 2;
T0 = 380;

[t, y] = reactor([0 50], [CA0 T0], 0.1);

CA = y(:,1);
T  = y(:,2);

subplot(2,1,1)
plot(t, CA, 'LineWidth', 2)
xlabel('Time')
ylabel('Concentration')
title('Concentration vs Time')

subplot(2,1,2)
plot(t, T, 'LineWidth', 2)
xlabel('Time')
ylabel('Temperature')
title('Temperature vs Time')