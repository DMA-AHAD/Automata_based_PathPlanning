from requests import get
from sys import argv
import numpy as np

def getTaskMatrix(ltl):
    HOA = get(f"https://spot.lre.epita.fr/api/translate/{ltl}?a=g&p=s&l=h").json()["automaton_hoa"]

    HOA = HOA.split("\n")


    vars = []
    start = 0
    end = 0
    states = 0

    states = HOA[2].split(" ")[1]
    start = HOA[3].split(" ")[1]

    states = int(states)
    start = int(start)

    #APstr = HOA[4][6:]
    APstr = "\"goal\" \"pick\" \"c\""

    #remove spaces from APstr

    APstr = APstr.replace(" ", "")

    readingVar = False
    currentVar = ""
    for char in APstr:
        if char == "\"":
            readingVar = not readingVar
        if readingVar and char != "\"":
            currentVar += char
        elif currentVar != "":
            vars.append(currentVar)
            currentVar = ""
    body = HOA[10:-1]

    #split body into lists of each state's transitions

    stateLines = []

    state = 0
    for line in body:
        if line.startswith("State: "):
            stateLines.append([])
            if "{0}" in line:
                end = state
            continue
        stateLines[-1].append(line)

    nextState = -1


    #transitions(0,1) will return the boolean expresssion for the transition from state 0 to state 1

    taskMatrix = [['f' for _ in range(states)] for _ in range(states)]
    for state, lines in enumerate(stateLines):
        readingExpr = False
        for line in lines:
            nextState = line.split(" ")[1]
            
            expr = line.split(" ")[0].replace("[", "").replace("]", "")
            
            for num, var in enumerate(vars):
                expr = expr.replace(str(num), var).replace("!", "~")
            
            taskMatrix[state][int(nextState)] = expr
    #Convert taskMatrix to matlab array format
    taskMatrixStr = "["
    for row in taskMatrix:
        taskMatrixStr += ', '.join(f'\"{k}\"' for k in row) + ';'
    taskMatrixStr += "]"
            
    return  start, end, taskMatrixStr,
        
def main():
    #ltl = argv[1]
    ltl = "F goal & (!goal U pick)"
    s,e,tm = getTaskMatrix(ltl)
    return s,e,tm


if __name__ == "__main__":
    s,e,tm = main()
        
            
            
            
        

        

        
        
        
    