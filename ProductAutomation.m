function [PA_Auto, PA_With_Vg] = ProductAutomation(TaskMatrix, newTaskMatrix, Output_of_Env, goal,pick)



PA_Auto_Cell=cell(size(TaskMatrix));

for i=1:height(newTaskMatrix)
    for j=1:length(newTaskMatrix)
        evalstr = newTaskMatrix(i,j); 
        PA_Auto_Cell{i,j} = eval(evalstr);
    end
end

PA_Auto=[];

for i=1:height(TaskMatrix)
    PA_Auto = [PA_Auto; horzcat(PA_Auto_Cell{i,:})];
end


PA_With_Vg = appendVirtualGoal(PA_Auto, width(Output_of_Env),length(Output_of_Env),[0]);

end

function vg=appendVirtualGoal(PA, envW, envH, endStates)
    zeroCol = zeros(envH,1);
    oneCol = ones(envH,1);

    numStates= width(PA) / envW;
    
    vgCol = [];
    vgRow = zeros(1,width(PA)+1);

    for node=0:1:(numStates-1)
        if ismember(node, endStates)
            vgCol = [vgCol; oneCol];
        else
            vgCol = [vgCol; zeroCol];
        end
    end

    vg = [PA vgCol; vgRow];

end