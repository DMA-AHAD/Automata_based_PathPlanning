% function [] = PlotTrajectory(path_xy, x_max, y_max, obstacles, nodes, goals, picks)
% 
% 
% % Testing different color
% % Color mapping arrays for obstacles
% greenObs = [1,11,21,31,41,51,61,71,81,20,30,40,50,60,70,80,90]; % trees
% yellowObs = [52,62,72]; % Reserved parking (Blue, not yellow)
% % Testing diffrent color
% 
% 
% %plot the graph and shortest path
% figure
% grid on
% hold on
% 
% % px = 0;
% % py = 0;
% 
% % 
% 
% 
% %     plot(path_xy(:,1)+0.5, path_xy(:,2)+0.5,'Linewidth',2,'Marker','o','Color',[1 0 0],'Markersize',5);
% % Plot the obstacle
% % h = fill([1,4,4,3,3,1],[2,2,4,4,3,3],'k');
% % h.FaceAlpha= 1;
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% %define obstacle's origin
% % obstacle_origin = [3 3];
% 
% %size of the obstracle
% % obstacle_size = [1 1];
% 
% %fill the map with the obstacle
% % for i = obstacle_origin(1): obstacle_origin(1)+ obstacle_size(1)
% %    for j = obstacle_origin(2): obstacle_origin(2) + obstacle_size(2)
% %        Map (i,j)= 1;
% %    end
% % end
% 
% 
% 
% %draw the obstacle using the patch command
% %patch( [obstacle_origin(1) obstacle_origin(1)+obstacle_size(1) obstacle_origin(1)+obstacle_size(1) obstacle_origin(1)], [obstacle_origin(2) obstacle_origin(2) obstacle_origin(2)+obstacle_size(2) obstacle_origin(2)+obstacle_size(2)],'k');
% 
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% % Plot the start and target locations
% % scatter(nodes(start_node,1)+0.5,nodes(start_node,2)+0.5,'o','g','filled');
% % scatter(nodes(goal_node,1)+0.5,nodes(goal_node,2)+0.5,'o','b','filled');
% 
% %make the grid cells fixed length
% set(gca,'xtick',0:1:x_max+1)
% set(gca,'ytick',0:1:x_max+1)
% 
% %define start and ending of axis
% axis([1 x_max+1 1 y_max+1])
% 
% for obstacle=obstacles
%     obsX = nodes(obstacle,1);
%     obsY = nodes(obstacle,2);
%     % I am testing different color
%     drawSquare(obsX, obsY, getObsColor(obstacle, greenObs, yellowObs))
%     % I am testing different color
%     % drawSquare(obsX, obsY, [.4,.4,.4])
% end
% 
% for goal = goals
%      drawSquare(nodes(goal,1),nodes(goal,2), [0,1,0]) % Green color
%     % drawSquare(nodes(goal,1),nodes(goal,2), [0,1,1]) % Blue color
%     % drawSquare(nodes(goal,1),nodes(goal,2), [1,1,1]) %  white color
%     % drawSquare(nodes(goal,1),nodes(goal,2), [1,0,1]) %  pink color
% end
% 
% for pick = picks
%     drawSquare(nodes(pick,1),nodes(pick,2), [1,1,0])
% end
% 
% carW = .5;
% carH = .5;
% 
% % Plot the path with the vehicle moving across it
% line_handle = plot(path_xy(:, 1) + 0.5, path_xy(:, 2) + 0.5, 'Linewidth', 2, 'Color', [1 0 0]);
% veh_handle = plot(path_xy(1, 1) + 0.5, path_xy(1, 2) + 0.5, 'Linewidth', 2, 'Marker', 'o', 'Color', [0 1 0], 'Markersize', 5);
% 
% % Move the vehicle along the path
% for i = 2:size(path_xy, 1)
% 
%     % Update vehicle position
%     vehX = path_xy(i, 1) + 0.5;
%     vehY = path_xy(i, 2) + 0.5;
% 
%     % Update vehicle plot
%     %set(veh_handle, 'XData', vehX, 'YData', vehY);
%     % r=rectangle('Position', [vehX-carW/2, vehY-carH/2, carW, carH]);
%     r=rectangle('Position', [vehX-carW/2, vehY-carH/2, carW, carH]);
% 
%     % Update path line
%     set(line_handle, 'XData', path_xy(1:i, 1) + 0.5, 'YData', path_xy(1:i, 2) + 0.5);
% 
%     % Pause for visualization (adjust as needed)
%     pause(0.2);
% 
%     if ismember(sub2ind([y_max,x_max],path_xy(i,1), path_xy(i,2)), picks)
%         pause(1);
%     end
%     if i < size(path_xy, 1)
%         delete(r);
%     end
% 
% end
% 
% end
% 
% 
% 
% function drawSquare(x,y,color)
%     xCoords = [x, x+1, x+1, x];
%     yCoords = [y, y, y+1, y+1];
%     patch(xCoords, yCoords, color); % Draw gray square for each obstacle
% end
% 
% 
% % I am Testing different color
% function color = getObsColor(obs, greenObs, yellowObs)
%     if ismember(obs, greenObs)
%         color = [0,0.3,0]; % Deep Green
%     elseif ismember(obs, yellowObs)
%         color = [0,1,1]; % blue (not yellow)
%     else
%         color = [.5,.5,.5]; % Default gray color
%     end
% end
% % I am Testing diffrent color
% 
% 
% 
% % %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 

% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Alphabet Version (For scenario-1)
%  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% function [] = PlotTrajectory(path_xy, x_max, y_max, obstacles, nodes, goals, picks)
% 
% % Load the logo image (put this at the top of your function)
% logo_img = imread('logo.png'); % Make sure to place 'logo.png' in the appropriate path
% 
% greenObs = [1,2,9,11,21,31,41,51,61,71,81,20,30,40,50,60,70,80,90,92,99]; 
% yellowObs = [52,62,72]; % It's blue actually
% blackObs = 57;
% 
% % Initialize your figure
% figure
% grid on
% hold on
% 
% % Set the axis ticks and boundaries
% set(gca,'xtick',0:1:x_max+1)
% set(gca,'ytick',0:1:x_max+1)
% axis([1 x_max+1 1 y_max+1])
% 
% 
% % Add Yellow Arrows in Columns 3 and 7 (Upward direction)
% columns_with_arrows = [2.8,5.8];
% row_positions_for_arrows = [2,4,6];  % Row positions for the arrows
% for col = columns_with_arrows
%     for row = row_positions_for_arrows
%         % annotation('arrow', [(col + 0.5)/x_max, (col + 0.5)/x_max], ...
%         %            [(row + 0.7)/y_max, (row + 1.5)/y_max], 'Color', 'yellow', 'HeadWidth', 15, 'HeadLength', 15);
%         annotation('arrow', [(col + 0.5)/x_max, (col + 0.5)/x_max], ...
%                    [(row + 0.7)/y_max, (row + 1.5)/y_max], 'Color', [0.9, 0.9, 0], 'HeadWidth', 15, 'HeadLength', 15,'LineWidth', 4);
%     end
% end
% 
% % Add Yellow Arrows in Columns 4 and 8 (Down direction)
% columns_with_arrows = [3.5,6.5];
% row_positions_for_arrows = [2,4,6];  % Row positions for the arrows
% for col = columns_with_arrows
%     for row = row_positions_for_arrows
%         % annotation('arrow', [(col + 0.5)/x_max, (col + 0.5)/x_max], ...
%         %            [(row + 0.7)/y_max, (row + 1.5)/y_max], 'Color', 'yellow', 'HeadWidth', 15, 'HeadLength', 15);
%         annotation('arrow', [(col + 0.5)/x_max, (col + 0.5)/x_max], ...
%                    [(row + 1.5)/y_max, (row + 0.7)/y_max], 'Color', [0.9, 0.9, 0], 'HeadWidth', 15, 'HeadLength', 15,'LineWidth', 4);
%     end
% end
% 
% % Plot obstacles, goals, and pick points
% for obstacle = obstacles
%     obsX = nodes(obstacle, 1);
%     obsY = nodes(obstacle, 2);
%     color = getObsColor(obstacle, greenObs, yellowObs,blackObs);
%     drawSquare(obsX, obsY, color)
%     text(obsX + 0.5, obsY + 0.5, getColorLetter(color), 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
% end
% 
% % Add this loop to place logos at the specific grid positions (12, 19, 81, 89)
% logo_positions = [12, 19, 82, 89];
% for pos = logo_positions
%     posX = nodes(pos, 1);
%     posY = nodes(pos, 2);
%     image('CData', flipud(logo_img), 'XData', [posX posX+1], 'YData', [posY posY+1]);
% end
% 
% for goal = goals
%      drawSquare(nodes(goal, 1), nodes(goal, 2), [0, 1, 0])
% end
% 
% for pick = picks
%     drawSquare(nodes(pick, 1), nodes(pick, 2), [1, 1, 0])
% end
% 
% carW = .5;
% carH = .5;
% 
% line_handle = plot(path_xy(:, 1) + 0.5, path_xy(:, 2) + 0.5, 'Linewidth', 2, 'Color', [1 0 0]);
% veh_handle = plot(path_xy(1, 1) + 0.5, path_xy(1, 2) + 0.5, 'Linewidth', 2, 'Marker', 'o', 'Color', [0 1 0], 'Markersize', 5);
% 
% for i = 2:size(path_xy, 1)
%     vehX = path_xy(i, 1) + 0.5;
%     vehY = path_xy(i, 2) + 0.5;
%     r=rectangle('Position', [vehX - carW / 2, vehY - carH / 2, carW, carH]);
%     set(line_handle, 'XData', path_xy(1:i, 1) + 0.5, 'YData', path_xy(1:i, 2) + 0.5);
%     pause(0.2);
%     if ismember(sub2ind([y_max, x_max], path_xy(i, 1), path_xy(i, 2)), picks)
%         pause(1);
%     end
%     if i < size(path_xy, 1)
%         delete(r);
%     end
% end
% 
% end
% 
% function drawSquare(x, y, color)
%     xCoords = [x, x + 1, x + 1, x];
%     yCoords = [y, y, y + 1, y + 1];
%     patch(xCoords, yCoords, color);
% end
% 
% function color = getObsColor(obs, greenObs, yellowObs,blackObs)
%     if ismember(obs, greenObs)
%         color = [0, 0.3, 0]; 
%     elseif ismember(obs, yellowObs)
%         color = [0, 1, 1]; 
%     elseif ismember(obs, blackObs)
%         color = [.2, .2, .2]; 
%     else
%         color = [.5, .5, .5]; 
%     end
% end
% 
% function letter = getColorLetter(color)
%     if isequal(color, [0, 0.3, 0])
%         letter = '';
%     elseif isequal(color, [0, 1, 1])
%         letter = 'R';
%     elseif isequal(color, [.2, .2, .2])
%         letter = 'O';
%     else
%         letter = 'P';
%     end
% end


%% Alphabet Version (For scenario-2)
%  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [] = PlotTrajectory(path_xy, x_max, y_max, obstacles, nodes, goals, picks)

% Load the logo image (put this at the top of your function)
logo_img = imread('logo.png'); % Make sure to place 'logo.png' in the appropriate path
logo_img1 = imread('logo1.png');
logo_img2 = imread('logo2.png');
logo_img3 = imread('logo3.png');
logo_img4 = imread('logo4.png');
logo_img5 = imread('logo5.png');
logo_img6 = imread('logo6.png');
logo_img7 = imread('logo7.png');
logo_img8 = imread('logo8.png');
logo_img9 = imread('logo9.png');
logo_img10 = imread('logo10.png');
logo_img11 = imread('logo11.png');
logo_img12 = imread('logo12.png');

greenObs = [1:7,10,11,12,13,25,37,49,61,73,85,97,109,121,133,14,26,38,50,62,74,86,98,110,122,134,23,35,47,59,71,83,95,107,119,131,136,143,24,36,48,60,72,84,96,108,120,132,144,135,137,138,139,140,141,142]; 
yellowObs = [55,67,79,91]; % It's blue actually
blackObs = 31;

% Initialize your figure
figure
grid on
hold on

% Set the axis ticks and boundaries
set(gca,'xtick',0:1:x_max+1)
set(gca,'ytick',0:1:x_max+1)
axis([1 x_max+1 1 y_max+1])


% Add Yellow Arrows in Columns 3 and 7 (Upward direction)
columns_with_arrows = [4.5,7.5];
row_positions_for_arrows = [4,6];  % Row positions for the arrows
for col = columns_with_arrows
    for row = row_positions_for_arrows
        % annotation('arrow', [(col + 0.5)/x_max, (col + 0.5)/x_max], ...
        %            [(row + 0.7)/y_max, (row + 1.5)/y_max], 'Color', 'yellow', 'HeadWidth', 15, 'HeadLength', 15);
        annotation('arrow', [(col + 0.5)/x_max, (col + 0.5)/x_max], ...
                   [(row + 0.7)/y_max, (row + 1.5)/y_max], 'Color', [0.9, 0.9, 0], 'HeadWidth', 15, 'HeadLength', 15,'LineWidth', 4);
    end
end

% Add Yellow Arrows in Columns 4 and 8 (Down direction)
columns_with_arrows = [3.7,6.8];
row_positions_for_arrows = [4,6];  % Row positions for the arrows
for col = columns_with_arrows
    for row = row_positions_for_arrows
        % annotation('arrow', [(col + 0.5)/x_max, (col + 0.5)/x_max], ...
        %            [(row + 0.7)/y_max, (row + 1.5)/y_max], 'Color', 'yellow', 'HeadWidth', 15, 'HeadLength', 15);
        annotation('arrow', [(col + 0.5)/x_max, (col + 0.5)/x_max], ...
                   [(row + 1.5)/y_max, (row + 0.7)/y_max], 'Color', [0.9, 0.9, 0], 'HeadWidth', 15, 'HeadLength', 15,'LineWidth', 4);
    end
end

% Plot obstacles, goals, and pick points
for obstacle = obstacles
    obsX = nodes(obstacle, 1);
    obsY = nodes(obstacle, 2);
    color = getObsColor(obstacle, greenObs, yellowObs,blackObs);
    drawSquare(obsX, obsY, color)
    text(obsX + 0.5, obsY + 0.5, getColorLetter(color), 'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
end

% Add this loop to place logos at the specific grid positions (12, 19, 81, 89)
logo_positions = [15, 22, 123, 130]; % For no parking sing
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

logo_positions = [20,9,125]; % For parking pass
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img1), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

logo_positions = [1:7,10,11,12,13,121,133,14,122,134,23,131,136,143,24,132,144,135,138,139,140,141,142]; % For Trees
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img2), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end


logo_positions = [21]; % For parking Entry
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img3), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end


logo_positions = [8]; % For parking Exit
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img4), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end


logo_positions = [25,37,49,61,73,85,97,109]; % For left side Houses
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img5), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

logo_positions = [36,48,60,72,84,96,108,120]; % For Right side Houses
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img6), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

logo_positions = [26,38,50,62,74,86,98,110,35,47,59,71,83,95,107,119]; % For left and side garden
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img7), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

logo_positions = [39]; % For right side car
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img8), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

logo_positions = [70]; % For right side walk
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img9), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end
% 
logo_positions = [128]; % For right side walk
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img10), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

logo_positions = [99]; % For right side walk
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img11), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

logo_positions = [55,67,79,91]; % For Reserved parking
for pos = logo_positions
    posX = nodes(pos, 1);
    posY = nodes(pos, 2);
    image('CData', flipud(logo_img12), 'XData', [posX posX+1], 'YData', [posY posY+1]);
end

% for goal = goals
%      drawSquare(nodes(goal, 1), nodes(goal, 2), [0, 1, 0]) % Green color
% end

% for pick = picks
%     drawSquare(nodes(pick, 1), nodes(pick, 2), [1, 1, 0]) % Yellow color
% end

carW = .5;
carH = .5;

line_handle = plot(path_xy(:, 1) + 0.5, path_xy(:, 2) + 0.5, 'Linewidth', 2, 'Color', [1 0 0]);
veh_handle = plot(path_xy(1, 1) + 0.5, path_xy(1, 2) + 0.5, 'Linewidth', 2, 'Marker', 'o', 'Color', [0 1 0], 'Markersize', 5);

for i = 2:size(path_xy, 1)
    vehX = path_xy(i, 1) + 0.5;
    vehY = path_xy(i, 2) + 0.5;
    r=rectangle('Position', [vehX - carW / 2, vehY - carH / 2, carW, carH]);
    set(line_handle, 'XData', path_xy(1:i, 1) + 0.5, 'YData', path_xy(1:i, 2) + 0.5);
    pause(0.2);
    if ismember(sub2ind([y_max, x_max], path_xy(i, 1), path_xy(i, 2)), picks)
        pause(2);
    end
    if i < size(path_xy, 1)
        delete(r);
    end
end

end

function drawSquare(x, y, color)
    xCoords = [x, x + 1, x + 1, x];
    yCoords = [y, y, y + 1, y + 1];
    patch(xCoords, yCoords, color);
end

function color = getObsColor(obs, greenObs, yellowObs,blackObs)
    if ismember(obs, greenObs)
        color = [0, 0.3, 0]; 
    elseif ismember(obs, yellowObs)
        color = [0, 1, 1]; 
    elseif ismember(obs, blackObs)
        color = [.2, .2, .2]; 
    else
        color = [.5, .5, .5]; 
    end
end

function letter = getColorLetter(color)
    if isequal(color, [0, 0.3, 0])
        letter = '';
    elseif isequal(color, [0, 1, 1])
        letter = 'R';
    elseif isequal(color, [.2, .2, .2])
        letter = 'O';
    else
        letter = 'P';
    end
end

