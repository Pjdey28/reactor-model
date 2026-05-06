clc; clear;

UA_vals = linspace(50,1000,20);
T0_vals = linspace(320,450,20);

data = [];
labels = [];

for i = 1:length(UA_vals)
    for j = 1:length(T0_vals)
        
        UA = UA_vals(i);
        T0 = T0_vals(j);
        
        [~, ~, ~, runaway] = reactor_model([0 50], [2 T0], 0.1, UA, 40000, 'First Order');
        
        data = [data; UA T0];
        labels = [labels; runaway];
        
    end
end

model = fitcsvm(data, labels);

save('ml_model.mat', 'model');