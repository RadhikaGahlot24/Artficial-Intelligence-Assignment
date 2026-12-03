clc; clear;
f = @(x) -(x-3)^2 + 10; 
current = 0; 
step = 1; 

while true 
    current_value = f(current); 
    neighbour = [current-1, current+1]; 
    values = [f(neighbour(1)), f(neighbour(2))]; 

    fprintf("step %d\n", step); 
    fprintf("current state: x = %d , f(x) = %.2f\n", current, current_value); 
    fprintf("neighbour x = %d , f(x) = %.2f\n", neighbour(1), values(1)); 
    fprintf("neighbour x = %d , f(x) = %.2f\n", neighbour(2), values(2)); 

    [best_value, idx] = max(values); 

    if best_value > current_value 
        current = neighbour(idx); 
        disp("moving to the best neighbour (Steepest Ascent)") 
    else 
        disp("no better neighbour found") 
        disp("local optimum reached") 
        break; 
    end 

    step = step + 1; 
end 

fprintf("\nFinal State: x = %d , f(x) = %.2f\n", current, f(current));
