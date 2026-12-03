clc; clear;

start = 'CBA';
goal = 'ABC';

open = {start};
parent = containers.Map;
action = containers.Map;
parent(start) = '';
step = 1;

while ~isempty(open) % continue until open list becomes empty
    % calculate heuristic value for every state in open list
    h = cellfun(@(x) sum(x ~= goal), open);
    [~, idx] = min(h); % ~ ignores the actual min value, idx stores position of min heuristic
    s = open{idx}; % select the best state

    % remove selected state from open list
    open(idx) = [];

    % display current state and its heuristic value
    fprintf("step %d: current = %s, heuristic = %d\n", ...
        step, s, sum(s ~= goal));
    step = step + 1; % increase step counter

    if strcmp(s, goal) % check whether goal state is reached
        disp("Goal State Reached")
        break;
    end

    for i = 1:length(s)-1
        ns = s;
        ns([i i+1]) = ns([i+1 i]);

        
        if ~isKey(parent, ns)
            parent(ns) = s;
            action(ns) = sprintf("swap %c and %c", s(i), s(i+1));
            open{end+1} = ns;
        end
    end
end
