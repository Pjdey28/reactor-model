function [t, y] = reactor_rk4_param(tspan, y0, h, UA)

t = tspan(1):h:tspan(2);
y = zeros(length(t),2);

y(1,:) = y0;

k0 = 1e6;
E = 50000;
R = 8.314;
deltaH = -50000;

rho = 1000;
Cp = 4.18;
V = 1;
Tc = 300;

for i = 1:length(t)-1
    
    CA = y(i,1);
    T  = y(i,2);
    
    k = k0 * exp(-E/(R*T));
    
    f = @(CA,T) [
        -k*CA;
        (-deltaH*k*CA)/(rho*Cp) + (UA*(Tc - T))/(rho*Cp*V)
    ];
    
    k1 = f(CA, T);
    k2 = f(CA + h*k1(1)/2, T + h*k1(2)/2);
    k3 = f(CA + h*k2(1)/2, T + h*k2(2)/2);
    k4 = f(CA + h*k3(1),   T + h*k3(2));
    
    y(i+1,:) = y(i,:) + (h/6)*(k1 + 2*k2 + 2*k3 + k4)';
    
end

end
clc; clear;

CA0 = 2;
T0 = 350;

UA_values = [50 200 500 1000];

figure;
hold on;

for i = 1:length(UA_values)
    
    UA = UA_values(i);
    
    [t, y] = reactor_rk4_param([0 50], [CA0 T0], 0.1, UA);
    
    plot(t, y(:,2), 'LineWidth', 2)
    
end

legend('UA=50','UA=200','UA=500','UA=1000')
xlabel('Time')
ylabel('Temperature')
title('Effect of Cooling on Reactor Temperature')
