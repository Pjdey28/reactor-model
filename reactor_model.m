function [t, y, T_max, runaway] = reactor_model(tspan, y0, h, UA, E, reactionType)

t = tspan(1):h:tspan(2);
y = zeros(length(t),2);
y(1,:) = y0;

% Parameters
k0 = 1e6;
R = 8.314;
deltaH = -100000;

rho = 1000;
Cp = 4.18;
V = 1;
Tc = 300;

T_max = y0(2);
runaway = false;

for i = 1:length(t)-1
    
    CA = y(i,1);
    T  = y(i,2);
    
    k = k0 * exp(-E/(R*T));

    switch reactionType
        case 'First Order'
            rA = -k * CA;
        case 'Second Order'
            rA = -k * CA^2;
    end
    
    f = @(CA,T) [
    rA;
    (-deltaH*(-rA))/(rho*Cp) + (UA*(Tc - T))/(rho*Cp*V)
    ];
    
    k1 = f(CA, T);
    k2 = f(CA + h*k1(1)/2, T + h*k1(2)/2);
    k3 = f(CA + h*k2(1)/2, T + h*k2(2)/2);
    k4 = f(CA + h*k3(1),   T + h*k3(2));
    
    y(i+1,:) = y(i,:) + (h/6)*(k1 + 2*k2 + 2*k3 + k4)';
    
    % Track max temp
    if y(i+1,2) > T_max
        T_max = y(i+1,2);
    end
    
    % Runaway check
    if y(i+1,2) > 450
        runaway = true;
        break;
    end
    
end
end