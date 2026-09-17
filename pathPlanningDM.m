function [physical_path, path_xy, nextTaskState] = pathPlanningDM(obstacles, physical_start, goals, C, PA_With_Vg, startState, Output_of_Env, nodes)


        %% 
        

% for i = 1:1:rw
%     for j = 1:1:cl
%             if TaskMatrix(i,j) == "!c"
%             T_matrix(i,j,1) = 2;
%             T_matrix(i,j,2) = 2;
%             T_matrix(i,j,3) = 0;
%             T_matrix(i,j,4) = 2;
%         elseif TaskMatrix(i,j) == "b&c"
%             T_matrix(i,j,1) = 2;
%             T_matrix(i,j,2) = 1;
%             T_matrix(i,j,3) = 1;
%             T_matrix(i,j,4) = 2;
%         elseif TaskMatrix(i,j) == "b&!c"
%             T_matrix(i,j,1) = 2;
%             T_matrix(i,j,2) = 1;
%             T_matrix(i,j,3) = 0;
%             T_matrix(i,j,4) = 2;
%         elseif TaskMatrix(i,j) == "0"
%             T_matrix(i,j,1) = 0;
%             T_matrix(i,j,2) = 0;
%             T_matrix(i,j,3) = 0;
%             T_matrix(i,j,4) = 0;
%         elseif TaskMatrix(i,j) == "1"
%             T_matrix(i,j,1) = 1;
%             T_matrix(i,j,2) = 1;
%             T_matrix(i,j,3) = 1;
%             T_matrix(i,j,4) = 1;
%         elseif TaskMatrix(i,j) == "c"
%             T_matrix(i,j,1) = 2;
%             T_matrix(i,j,2) = 2;
%             T_matrix(i,j,3) = 1;
%             T_matrix(i,j,4) = 2;     
%         
%         end
%     end
% end        
% 
% 
% for i=1:length(TaskMatrix)
%     for j=1:length(TaskMatrix)
%         TT(i,j,1)={[T_matrix(i,j,1) T_matrix(i,j,2) T_matrix(i,j,3) T_matrix(i,j,4)]};
%     end
% end
% 
% 
% [r,c]=size(Output_of_Env);
% 
% 
% 
% TaskMatrix=TT;
% 
% [m,n]=size(TT);
% L=m*n;
% for i=1:L  % from i=1 to length of TaskMarix (which is 3) and this for loop will run 3 times
%     X(:,:,i)=TaskMatrix{i}; % And I create a X for 3 dimentional matix, the advantage of this: In TaskMatrix valuse are in
%                             % situated like cell. I can't work with it. I
%                             % have to extract these data's as a Matrix. So,
%                             % I bring them in X as a Matix. There is no
%                             % cell now []. So, purspose of 12-19 is to
%                             % convert the cell to matix.
% end
% 
% 
% B=zeros(r,c,L);
% 
% for i=1:L
%     for j=1:r
%         if X(:,j,i)==0 % cheking is there any 0 or not!
%             B(:,j,i)=0;
%         else B(:,j,i)=Output_of_Env(:,j);
%         end
%     end
% end
% Product=zeros(m*n*r,c);
% 
% for i=1:m
% for j=1:L
%     Product((j-1)*r+1:j*r,:)=B(:,:,j);
% end
% Product_Auto(:,:,i)=Product((i-1)*m*r+1:i*m*r,:)
% end
% Product_Automata=[Product_Auto(:,:,1) Product_Auto(:,:,2) Product_Auto(:,:,3)]


%  cost matrix


start_node= getStartNode(physical_start, double(startState), length(Output_of_Env));


shortestPath = []; % Initializing 2 empty arrays: ShortestPath and shortestDist. These arrays has been used to store the shortest path and shortest distance that has been found so far.
shortestDist = 900000000000;
for goal = goals  % It enters a loop that iterates over each goal node in the "goals" array.

    [dist,path]=dijkstra1(PA_With_Vg,C,start_node,goal); % frunction returning 2 values: dist & path
     % Here, dist: it's the shortest distance between the start node and the current goal node,
     %       path: it's shortest path between the start node and the current goal node.
    if dist < shortestDist % Have to check, if the distance found by Dijkstra's algo is shorter than the shortest distance found so far. If it is, then it updates the shortest distance and shortest path arrays.
        shortestDist = dist; 
        shortestPath = path; 
    end
    % after iterating over all the goal nodes, the code sets 'dist and 'path' to the values in the "shortestDist" & "shortestPath" arrays, respectively.
end

dist = shortestDist;
path = shortestPath; 

%[dist,path]=dijkstra1(Output_of_Env,C,start_node,goal_node);
dist
path
% [dist,path]=dijkstra1(A1,C1,start_node1,goal_node1);

path = transpose(path);
path

% Preserve the task-automaton state associated with the next
% product-automaton node used for replanning.
num_physical_nodes = length(Output_of_Env);
if size(path,1) >= 2
    next_product_node = path(2);
    nextTaskState = floor((next_product_node - 1) / num_physical_nodes);
else
    nextTaskState = double(startState);
end

%% 

% physical_path = [];

% for k = 1:size(path,1)
%     physPath = mod(path(k), width(Output_of_Env));
%     if physPath==0
%         physical_path(k)=width(Output_of_Env);
%         continue;
%     end
%     physical_path(k)=physPath;
%     
% end


%%  Generalization
%   virtual = true % When uisng virtual assing true,else false
virtual = false

if virtual == true
    dewan = size(path,1)-1
elseif virtual == false
    dewan = size(path,1)
end
num_physical_paths = length(Output_of_Env);

for k = 1:dewan
    path_index = mod(path(k) - 1, num_physical_paths) + 1;
    physical_path(k) = path_index;
end

physical_path


% 
% for k = 1:size(path,1)
%     if (path(k) == 1) || (path(k) == 25 ) || (path(k) == 49) || (path(k) == 73)
%         physical_path(k) = 1;
%     elseif (path(k) == 2) || (path(k) == 26) ||  (path(k) == 50) || (path(k) == 74)
%         physical_path(k) = 2;
%     elseif (path(k) == 3) || (path(k) == 27) || (path(k) == 51) || (path(k) == 75)
%         physical_path(k) = 3;
%     elseif (path(k) == 4) || (path(k) == 28) || (path(k) == 52) || (path(k) == 76)
%          physical_path(k) = 4;
%     elseif (path(k) == 5) || (path(k) == 29) || (path(k) == 53) || (path(k) == 77)
%         physical_path(k) = 5;
%     elseif (path(k) == 6) || (path(k) == 30) || (path(k) == 54) || (path(k) == 78)
%         physical_path(k) = 6;
%     elseif (path(k) == 7) || (path(k) == 31) || (path(k) == 55) || (path(k) == 79)
%         physical_path(k) = 7;
%     elseif (path(k) == 8) || (path(k) == 32) || (path(k) == 56) || (path(k) == 80)
%         physical_path(k) = 8;
%     elseif (path(k) == 9) || (path(k) == 33) || (path(k) == 57) || (path(k) == 81)
%         physical_path(k) = 9;
%     elseif (path(k) == 10) || (path(k) == 34) || (path(k) == 56) || (path(k) == 82)
%         physical_path(k) = 10;
%     elseif (path(k) == 11) || (path(k) == 35) || (path(k) == 57) || (path(k) == 83)
%         physical_path(k) = 11;
%     elseif (path(k) == 12) || (path(k) == 36) || (path(k) == 58) || (path(k) == 84)
%         physical_path(k) = 12;
%     elseif (path(k) == 13) || (path(k) == 37) || (path(k) == 59) || (path(k) == 85)
%         physical_path(k) = 13;
%     elseif (path(k) == 14) || (path(k) == 38) || (path(k) == 60) || (path(k) == 86)
%         physical_path(k) = 14;
%     elseif (path(k) == 15) || (path(k) == 39) || (path(k) == 61) || (path(k) == 87)
%         physical_path(k) = 15;
%     elseif (path(k) == 16) || (path(k) == 40) || (path(k) == 62) || (path(k) == 88)
%         physical_path(k) = 16;
%     elseif (path(k) == 17) || (path(k) == 41) || (path(k) == 63) || (path(k) == 89)
%         physical_path(k) = 17;
%     elseif (path(k) == 18) || (path(k) == 42) || (path(k) == 64) || (path(k) == 90)
%         physical_path(k) = 18;
%     elseif (path(k) == 19) || (path(k) == 43) || (path(k) == 65) || (path(k) == 91)
%         physical_path(k) = 19;
%     elseif (path(k) == 20) || (path(k) == 44) || (path(k) == 66) || (path(k) == 92)
%         physical_path(k) = 20;
%     elseif (path(k) == 21) || (path(k) == 45) || (path(k) == 67) || (path(k) == 93)
%         physical_path(k) = 21;
%     elseif (path(k) == 22) || (path(k) == 46) || (path(k) == 68) || (path(k) == 94)
%         physical_path(k) = 22;
%     elseif (path(k) == 23) || (path(k) == 47) || (path(k) == 69) || (path(k) == 93)
%         physical_path(k) = 23;
%     elseif (path(k) == 24) || (path(k) == 48) || (path(k) == 70) || (path(k) == 94)
%         physical_path(k) = 24;
% %     else
% %         physical_path(k) = 24;
%         
%     end
% end
% physical_path
%% 

% Get xy coordinates of nodes from the node number

for j= 1:dewan % So,Path= what ever the path we have obtained from Dijkstar's Algo.We use this size of path and run this number of time our for loop
        path_xy(j,:) = [nodes(physical_path(j),1) nodes(physical_path(j),2)];   
end



% for j= 1:size(path,1) % So,Path= what ever the path we have obtained from Dijkstar's Algo.We use this size of path and run this number of time our for loop
%     path_xy (j,:) = [nodes1(path(j),1) nodes1(path(j),2)];
% end

% Explanation of for loop: middle line is to extract the x-coordinate of
% the node and the y-coordinate of the node.We have the node number
% [nodes(path(j),1], which is in the "path" and that we get from Dijkstra's
% Algorithm. And then we use the number to get the x-coordinate of that
% node from the array, that is stored in workshpace(nodes)
% In line 8, we also define it.
% suppose in line-8: node (2,1), we put it in line 44, nodes(path(j),1=2
% and nodes(path(j),2 = 1 and (j,:) here j is the J^th row and ':' is for 
% both the two columns
% x and y, it will be stored in the new path which is path_xy. Now we get
% the x and y coordinate of the path. then we end the for lope.




end

% return

function node = getStartNode(node, startState, lengthOfEnv)
    node = node + startState * lengthOfEnv;
end

function newTaskMatrix = convertTaskMatrix(taskMatrix, sliceName, envName) 
    newTaskMatrix = strings(size(taskMatrix));
    for i=1:height(taskMatrix)
        for j = 1:length(taskMatrix)
            origLogicString = taskMatrix(i,j);
             if origLogicString == "t" 
                 newTaskMatrix(i,j)= envName;
                 continue
             end
            if origLogicString == "f"
                newTaskMatrix(i,j)= "0 & "+envName;
                continue
            end


            newLogicString = envName+"&(";
            
            readingNumber = false;
            currentNumber = "";
            for k=1:strlength(origLogicString)
                c = extract(origLogicString,k);
                if ~isstrprop(c,"digit")
                    if readingNumber
                        readingNumber = false;
                        newLogicString = newLogicString + sliceName + '{' + currentNumber + '}';
                        currentNumber = "";
                    end

                    
                    newLogicString = newLogicString + currentNumber;
                    currentNumber = "";
                    newLogicString = newLogicString +c;
                    continue
                end
                readingNumber = true;
                currentNumber = currentNumber + c;

                if k == strlength(origLogicString) && readingNumber
                    newLogicString = newLogicString + sliceName + '{' + currentNumber + '}';
                end


                %newLogicString = newLogicString + sliceName + '{' + idx + '}';
            end

            newTaskMatrix(i,j)=newLogicString+")";
        end
    end
end

function    num = letterToNumber( letter )
    num= int16(double( upper(letter))-64 );
end





