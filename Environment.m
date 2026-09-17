function [Output_of_Env, nodes] = Environment(row, col, obstacles)

%Define maximum size of grid
x_max=col;
y_max=row;

% Initialize the nodes vector
nodes = zeros(x_max * y_max, 2);

% Populate the nodes vector with grid coordinates
index = 1;
for y = 1:y_max
    for x = 1:x_max
        nodes(index, :) = [x, y];
        index = index + 1;
    end
end

%%%%%%%%%%%%%%%%%%%%%%%%%% Environment Matrix %%%%%%%%%%%%%%%%%%

A=zeros(row,col);
B=zeros(row,col);

Index = 12; % it should be expressed in terms of row and/or col


for i=1:row
    for j=1:col
        B(i,j)=(i-1)*Index+j;
    end
end


Output_of_Env=eye(row*col,row*col);

[m,n]=size(Output_of_Env);

for i=1:row
    for j=1:col

        if j+1<=col && A(i, j+1)==0
            Output_of_Env((i-1)*Index+j,B(i,j+1))=1;
        end
        if i+1<=row && A(i+1,j)==0
            Output_of_Env((i-1)*Index+j,B(i+1,j))=1;
        end
        if j-1>0 && A(i, j-1)==0
            Output_of_Env((i-1)*Index+j,B(i,j-1))=1;
        end
        if i-1>0 && A(i-1,j)==0
            Output_of_Env((i-1)*Index+j,B(i-1,j))=1;
        end
    end
end
%% For scenario-1 
% Output_of_Env(48,58) = 0;
% Output_of_Env(47,37) = 0;
% Output_of_Env(14,24) = 0;
% Output_of_Env(24,34) = 0;
% Output_of_Env(34,44) = 0;
% Output_of_Env(44,54) = 0;
% Output_of_Env(54,64) = 0;
% Output_of_Env(64,74) = 0;
% Output_of_Env(74,84) = 0;
%% For scenario-1

Output_of_Env(42,43) = 0
Output_of_Env(30,29) = 0;
% Output_of_Env(40,41) = 0;

for i=1:m
    for j=1:n
        for k=1:length(obstacles)
            if i==obstacles(k)
                Output_of_Env(i,j)=0;
            end
            if j==obstacles(k)
                Output_of_Env(i,j)=0;
            end
     
        
        end
    end
end
Output_of_Env

end