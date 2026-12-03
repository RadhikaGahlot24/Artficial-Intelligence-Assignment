clc; clear;
x=[0 0 ;
    0 1;
    1 0;
    1 1];
T = [0; 1; 1; 0];
input_neurons = 2;
hidden_neurons = 2;
output_neurons = 1;
learning_rate = 0.5;
epochs = 5000;
W1 = rand(hidden_neurons , input_neurons);
b1 = rand(hidden_neurons,1);

W2 = rand(output_neurons, hidden_neurons);
b2 = rand(output_neurons,1);
% step 4 : activation function

sigmoid = @(x) 1./(1 + exp(-x));
sigmoid_derivative = @(y) y.*(1 - y);

%step 5: training using backpropogation

for epoch = 1:epochs
    for i = 1:4

        %forward pass
        z1 = W1 *x(i,:)' + b1;
        a1 = sigmoid(z1);
        z2 = W2 *a1 + b2;
        y = sigmoid(z2);

        %error
        error = T(i) - y;
        %backward pass
        delta_output = error * sigmoid_derivative(y);
        delta_hidden = (W2' * delta_output .* sigmoid_derivative(a1));

        %update weights
        W2 = W2 + learning_rate * delta_output * a1';
        b2 = b2 + learning_rate * delta_output;

        W1 = W1 + learning_rate * delta_hidden * x(i,:);
        b1 = b1 + learning_rate * delta_hidden;
    end
end

%step 6 : test network
disp("BACKPROPAGATION NEURAL NETWORK OUTPUT")
disp("INPUT1   INPUT2   OUTPUT")
for i = 1:4
    z1 = W1 * x(i,:)' + b1;
    a1 = sigmoid(z1);

    z2 = W2 * a1 + b2;
    y = sigmoid(z2);
    fprintf(" %d     %d    %.3f\n", x(i,1), x(i,2), y);
end