clc; clear;

% Input and target data
x = [1 2 3 4 5];
T = [2 4 6 8 10];

% Create feedforward neural network
net = feedforwardnet(5);

% Hide training window (Fixed capitalization and spelling)
net.trainParam.showWindow = false;

% Configure network
net = configure(net, x, T);

% Output before training
y_before = net(x);

% Train the network
net = train(net, x, T);
y_after = net(x);

% Display results
disp("Feedforward Neural Network Output")
disp("Input Target Before_training After_training")
for i = 1:length(x)
    fprintf("%d     %d      %.2f            %.2f\n", ...
        x(i), T(i), y_before(i), y_after(i)); % Added (i) to y_before
end
