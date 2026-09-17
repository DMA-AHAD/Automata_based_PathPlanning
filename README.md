# LTL-Based Path Planning with Product Automaton and Replanning

## Overview

This project implements grid-based path planning using **Linear Temporal Logic (LTL)**, a **task automaton**, an **environment representation**, a **product automaton**, and **Dijkstra's shortest-path algorithm**.

The main workflow is:

1. Create the grid environment.
2. Convert the LTL task into a task matrix.
3. Combine the task constraints with the environment to construct the product automaton.
4. Use Dijkstra's algorithm to find the shortest valid path.
5. Convert product-automaton states back to physical grid locations.
6. Move/replan iteratively until the physical goal is reached.
7. Visualize the resulting trajectory.

The current example uses the LTL specification:

```text
F goal & (!goal U pick)
```

Conceptually, this requires the system to eventually reach the goal while satisfying the required `pick` condition before reaching the goal.

---

## Main Files

### `TestDM.m`

Main MATLAB script.

It defines:

- initial physical node
- goal node
- grid dimensions
- obstacles
- pick location
- LTL task
- replanning loop

It calls the other functions required to construct the environment, task matrix, product automaton, shortest path, and trajectory visualization.

---

### `Environment.m`

Creates the physical grid environment.

Main outputs:

- `Output_of_Env` — environment connectivity/adjacency matrix
- `nodes` — mapping between node numbers and `(x,y)` grid coordinates

Obstacle nodes are removed from the valid environment connectivity.

---

### `LTL2TaskMatrix.m`

Converts the LTL specification into a MATLAB task-matrix representation.

It calls:

```text
TMGenerator.py
```

and converts the returned logical transition expressions into matrices that can be combined with the environment representation.

---

### `TMGenerator.py`

Generates the task automaton representation from the LTL formula.

It communicates with the Spot LTL translation service and converts the returned automaton into a task matrix that MATLAB can use.

Python dependencies include:

```text
requests
numpy
```

An Internet connection is required when the Spot translation service is used.

---

### `getSlices.m`

Creates individual matrix slices from the environment matrix.

These slices are used to represent specific physical propositions/nodes when constructing task-dependent transitions.

---

### `getVarSlices.m`

Combines selected environment slices.

It is used to construct proposition matrices such as:

```matlab
pick = getVarSlices(picks, envSlices);
goal = getVarSlices(goals, envSlices);
```

---

### `ProductAutomation.m`

Constructs the product automaton by combining:

- the environment representation
- the task-automaton transition conditions

It also appends the virtual-goal structure used by the planner.

---

### `dijkstra1.m`

Implements Dijkstra's shortest-path algorithm.

It searches the product automaton rather than only the physical environment, allowing the generated path to satisfy both:

- spatial/environment constraints
- LTL/task constraints

---

### `pathPlanningDM.m`

Performs shortest-path planning on the product automaton.

Main responsibilities include:

1. Convert the current physical state and task-automaton state into the corresponding product-automaton node.
2. Run Dijkstra's algorithm.
3. Select the shortest path to the requested goal.
4. Convert product-automaton nodes back to physical nodes.
5. Generate `(x,y)` coordinates for plotting.
6. Return the task-automaton state associated with the next product transition so that replanning continues from the correct product state.

Current outputs are:

```matlab
[physical_path, path_xy, nextTaskState]
```

---

### `PlotTrajectory.m`

Visualizes the parking/grid environment and the planned trajectory.

It displays:

- obstacles/environment objects
- directional information
- parking-related symbols
- vehicle trajectory
- vehicle movement along the path

The current visualization expects image files such as:

```text
logo.png
logo1.png
logo2.png
...
logo12.png
```

These files should be available in the MATLAB working directory or MATLAB path.

---

## Current Scenario

The current configuration in `TestDM.m` uses:

```matlab
start_node = 51;
goals = 8;

row = 12;
col = 12;

picks = [20];

LTLTask = "F goal & (!goal U pick)";
```

The obstacle list is also defined directly in `TestDM.m`.

---

## Important Replanning Logic

A product-automaton state contains two pieces of information:

```text
Physical environment state
+
Task-automaton state
```

Therefore, during replanning, it is not sufficient to update only the physical node.

For example, two consecutive product states may correspond to:

```text
(q1, physical node 20)
        ↓
(q2, physical node 20)
```

The physical location has not changed, but the task automaton has progressed.

The updated implementation therefore preserves both states.

In `pathPlanningDM.m`, the next task state is extracted from the next product-automaton node and returned as:

```matlab
nextTaskState
```

In `TestDM.m`, after one product transition:

```matlab
start_node = physical_path(2);
startState = nextTaskState;
```

This prevents the task automaton from incorrectly resetting during every replanning iteration.

The initial task matrix and initial task-automaton state are also created before the replanning loop so that `startState` is not overwritten on every iteration.

---

## Software Requirements

### MATLAB

MATLAB is required to run the main project.

MATLAB must also be configured to call Python because `LTL2TaskMatrix.m` imports:

```python
TMGenerator
```

You can inspect the Python environment MATLAB is using with:

```matlab
pyenv
```

---

### Python

A compatible Python installation is required.

Install the Python dependencies if necessary:

```bash
pip install requests numpy
```

---

### Internet Connection

`TMGenerator.py` currently requests an automaton from the Spot web service.

Therefore, Internet access is required when generating the task matrix through this implementation.

---

## Project Folder

A typical project folder should contain:

```text
Project/
│
├── TestDM.m
├── Environment.m
├── getSlices.m
├── getVarSlices.m
├── LTL2TaskMatrix.m
├── ProductAutomation.m
├── pathPlanningDM.m
├── dijkstra1.m
├── PlotTrajectory.m
├── TMGenerator.py
│
├── logo.png
├── logo1.png
├── logo2.png
├── ...
└── logo12.png
```

Keep the required `.m`, `.py`, and visualization image files in the MATLAB working directory or add their locations to the MATLAB path.

---

## How to Run

### 1. Open MATLAB

Set the MATLAB current folder to the project directory.

You can verify it with:

```matlab
pwd
```

---

### 2. Check Python

Run:

```matlab
pyenv
```

Make sure MATLAB can access the Python installation containing `requests` and `numpy`.

---

### 3. Run the main script

Execute:

```matlab
TestDM
```

The program will:

```text
Create environment
      ↓
Generate task matrix from LTL
      ↓
Construct product automaton
      ↓
Run Dijkstra
      ↓
Convert product path to physical path
      ↓
Move/replan
      ↓
Plot trajectory
      ↓
Repeat until goal is reached
```

---

## Replanning / Dynamic Obstacle Example

The current script includes:

```matlab
if counter == 5
    ...
end
```

This modifies the obstacle set after several replanning iterations.

The environment and product automaton are then reconstructed using the updated environment, allowing the path planner to replan around the changed obstacle configuration.

---

## Product-State to Physical-State Conversion

If the physical environment contains `N` nodes, product states are organized in blocks corresponding to task-automaton states.

The physical node is recovered using:

```matlab
path_index = mod(path(k) - 1, N) + 1;
```

The corresponding task-automaton state is recovered using:

```matlab
taskState = floor((productNode - 1) / N);
```

Together, these recover the two components of the product state.

---

## Notes

- Do not remove repeated physical nodes from a path automatically. A repeated physical node can represent a valid transition between two task-automaton states while the vehicle remains at the same physical location.
- The product automaton should be treated as the planning state space.
- During iterative replanning, both the physical state and task-automaton state must be retained.
- The LTL specification, task automaton, product automaton, and Dijkstra search remain unchanged by the replanning-state correction.

---

## Entry Point

Run:

```matlab
TestDM
```

to execute the complete simulation.
