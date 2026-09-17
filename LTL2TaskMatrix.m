function [TaskMatrix, newTaskMatrix, startState, endState] = LTL2TaskMatrix(LTLTask)

pymod = py.importlib.import_module("TMGenerator");
py.importlib.reload(pymod);


% res = pymod.getTaskMatrix("F goal & (!goal U pick)");
res = pymod.getTaskMatrix(LTLTask);

startState = string(res(1));
endState = string(res(2));

taskMatrixStr = string(res(3));


TaskMatrix = eval(taskMatrixStr);

newTaskMatrix = convertTaskMatrix(TaskMatrix, 'envSlices', 'Output_of_Env');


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
