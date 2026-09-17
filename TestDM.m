clear all
close all
clc
%%
counter = 0;
% start_node = 36; % For scenario-1 
start_node = 51;
% goals = 93; % For scenario-1 
goals = 8;
% row = 10;% For scenario-1
row = 12;
% col = 10;% For scenario-1
col = 12;
% obstacles = [2,3,4,5,6,7,8,9,11,21,31,41,51,61,71,81,22,32,42,52,62,72,25,35,45,55,65,75,26,46,56,66,76,29,39,49,59,69,79,20,30,40,50,60,70,80,90,92,94,95,96,97,98,99]; % For scenario-1 
 obstacles = [1:7,10,11,12,13,14,16:19,23,24,25,26,27,34,35,36,37,38,39,46,47,48,49,50,54,55,58,59,60,61,62,63,66,67,70,71,72,73,74,75,78,79,82,83,84,85,86,87,90,91,94,95,96,97,98,99,106,107,108,109,110,111,118,119,120,121,122,124,126:129,131,132,133,134,135,136,138:144]
 % obstacles = []

%% Create the Task Matrix once so the task-automaton state is not reset during replanning
% LTLTask = "F goal"; % For scenario-1 
LTLTask = "F goal & (!goal U pick)"
[TaskMatrix, newTaskMatrix, startState, endState] = LTL2TaskMatrix(LTLTask);

while start_node ~= goals % might need to be changed for multiple goals
%% Create the Environment
[Output_of_Env, nodes] = Environment(row, col, obstacles);

% picks= []; % For scenario-1 
picks= [20];
%% I have no idea what it does!!
envSlices = getSlices(Output_of_Env);

%pick = "(l|n|r|x)";
%goal = "(k|t|v)";

pick = getVarSlices(picks, envSlices);
goal = getVarSlices(goals, envSlices);
%% Create Product Automata
[PA_Auto, PA_With_Vg] = ProductAutomation(TaskMatrix, newTaskMatrix, Output_of_Env, goal,pick);
%% Cost Matrix
C= ones(size(PA_With_Vg));


    counter = counter + 1;
    [physical_path, path_xy, nextTaskState] = pathPlanningDM(obstacles, start_node, goals, C, PA_With_Vg, startState, Output_of_Env, nodes);
    start_node = physical_path(2);
    startState = nextTaskState;
    pause(1)
    PlotTrajectory(path_xy, col, row, obstacles, nodes, goals, picks)

    if counter == 5
        % obstacles = [2,3,4,5,6,7,8,9,11,21,31,41,51,61,71,81,22,32,42,52,62,72,25,35,45,55,65,75,26,46,56,66,76,29,39,49,59,69,79,20,30,40,50,60,70,80,90,92,94,95,96,97,98,99, 57]; % For scenario-1 
         obstacles = [1:7,10,11,12,13,14,16:19,23,24,25,26,27,34,35,36,37,38,39,46,47,48,49,50,54,55,58,59,60,61,62,63,66,67,70,71,72,73,74,75,78,79,82,83,84,85,86,87,90,91,94,95,96,97,98,99,106,107,108,109,110,111,118,119,120,121,122,124,126:129,131,132,133,134,135,136,138:144,31]
    end

    % keyboard
end





