clc; clear;

% Initial conditions
CA0 = 2;
T0 = 380;

% Run simulation
[t, y, T_max, runaway] = reactor_safe([0 50], [CA0 T0], 0.1, 200);

CA = y(:,1);
T  = y(:,2);

%Conversion
conversion = (CA0 - CA(end)) / CA0;

% Display results
fprintf('Maximum Temperature = %.2f K\n', T_max);
fprintf('Conversion = %.2f %%\n', conversion*100);

if runaway
    fprintf('Status: Runaway occurred\n');
else
    fprintf('Status: Safe operation\n');
end

% Plot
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