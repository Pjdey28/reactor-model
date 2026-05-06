clc; clear;

CA0 = 2;
T0 = 380;

UA_values = linspace(50, 1000, 20);

best_UA = 0;
best_conversion = 0;

for i = 1:length(UA_values)
    
    UA = UA_values(i);
    
    [t, y, T_max, runaway] = reactor_safe([0 50], [CA0 T0], 0.1, UA);
    
    CA = y(:,1);
    conversion = (CA0 - CA(end)) / CA0;
    
    % Optimization condition
    if ~runaway && conversion > best_conversion
        best_conversion = conversion;
        best_UA = UA;
    end
    
end

fprintf('Optimal UA = %.2f\n', best_UA);
fprintf('Maximum Safe Conversion = %.2f %%\n', best_conversion*100);