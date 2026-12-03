clc; clear;

start = [3 3 0];
goal = [0 0 1];
moves = [1 0; 2 0; 0 1; 0 2; 1 1];

queue = {start};
visited = start;
parent = zeros(16, 3);
found = false;

while ~isempty(queue)
    current = queue{1};
    queue(1) = [];

    if isequal(current, goal)
        found = true;
        break;
    end

    for i = 1:5
        m = moves(i, 1);
        c = moves(i, 2);

        if current(3) == 0
            next = [current(1) - m, current(2) - c, 1];
        else
            next = [current(1) + m, current(2) + c, 0];
        end

        m_left = next(1);
        c_left = next(2);

        if m_left < 0 || m_left > 3 || c_left < 0 || c_left > 3
            continue;
        end

        if (m_left > 0 && m_left < c_left) || (3 - m_left > 0 && 3 - m_left < 3 - c_left)
            continue;
        end

        if ~ismember(next, visited, 'rows')
            visited = [visited; next];
            queue{end+1} = next;
            parent(size(visited, 1), :) = current;
        end
    end
end

if found
    path = goal;
    current = goal;
    while ~isequal(current, start)
        index = find(ismember(visited, current, 'rows'), 1);
        current = parent(index, :);
        path = [current; path];
    end

    disp('Step   LeftBank   RightBank   Boat');
    for i = 1:size(path, 1)
        M = path(i, 1);
        C = path(i, 2);
        B = path(i, 3);

        if B == 0
            boat = 'Left';
        else
            boat = 'Right';
        end

        fprintf('%2d      (%d,%d)      (%d,%d)     %s\n', i-1, M, C, 3-M, 3-C, boat);
    end
else
    disp('No Solution Found');
end
