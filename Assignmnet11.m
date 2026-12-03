%feedforward
clc; clear;
%step 1 : training  data
X = [1 2 3 4 5];     %input
T = [2 4 6 8 10];     %target ( y = 2x)

X = X';           %convert to column vector Transpose 
T = T';

%step 2 : network parameters

input_neurons = 1;
hidden_neurons = 3;
output_neurons = 1;
learning_rate = 0.1;
epochs = 5000;

%step 2 : initialize weights & biases

W1 = rand(hidden_neurons , input_neurons);
b1 = rand(hidden_neurons,1);

W2 = rand(output_neurons, hidden_neurons);
b2 = rand(output_neurons,1);

%Step 4 : Activation function
sigmoid = @(x) 1./(1 + exp(-x));
sigmoid_derivative = @(x) x.*(1 - x);

linear = @(x) x;    %Linear activation
linear_derivative = @(x) 1;

%step 5 : output before training 
disp("Output Before Training")
for i = 1:length(X)
    z1 = W1 * X(i) + b1;
    a1 = sigmoid(z1);
    z2 = W2 * a1 + b2;
    y = linear(z2);

    fprintf("input: %d Output: %.3f\n" , X(i),y);
end

% step 6: training using back propagation 

for epoch = 1:epochs
    for i = 1:length(X)
        %forward pass
        z1 = W1 * X(i) + b1;
        a1 = sigmoid(z1);

        z2 = W2 * a1 + b2;
        y = linear(z2);

        %error
        error = T(i) - y;

        %back propagation
        delta_output = error * linear_derivative(z2);
        delta_hidden = (W2' * delta_output .* sigmoid_derivative(a1));
        % weight &  Bias Update
        W2 = W2 + learning_rate * delta_output * a1';
        b2 = b2 + learning_rate * delta_output;

        W1 = W1 + learning_rate * delta_hidden * X(i);
        b1 = b1 + learning_rate * delta_hidden;

    end
end
%step : Output after training 
disp(" ")
disp("Output After training")

for i = 1:length(X)
    z1 = W1 * X(i) + b1;
    a1 = sigmoid(z1);

    z2 = W2 * a1 + b2;
    y = linear(z2);

    fprintf("Input: %d Output: %.3f target: %d\n", ...
        X(i),y,T(i));
end
