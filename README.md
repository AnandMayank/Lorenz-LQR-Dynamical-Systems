# Dynamical Systems Simulations in MATLAB

This repository contains MATLAB implementations exploring concepts from nonlinear dynamics and control theory.

## Contents

### Lorenz Attractor Simulation (`lorenz.m`)
Numerical simulation of the Lorenz system using `ode45` with parameters σ=10, ρ=28, β=8/3. The script solves the system over a 50-second window and produces a 3D phase-space trajectory illustrating the characteristic butterfly attractor and sensitivity to initial conditions.

### Lorenz Neural Approximation (`LorenzNN.m`)
A preliminary experiment that generates 100 random training trajectories from the Lorenz system and trains a three-layer feedforward neural network (logsig → radbas → purelin) to approximate the discrete-time dynamics. The trained network is then used to propagate a trajectory forward and compare against the ODE solution.

### LQR Controller Design (`LQR.m`, `LQR_1.m`)
Implementation of a Linear Quadratic Regulator for trajectory tracking on a simplified prismatic arm model.

- **`LQR.m`** — Baseline LQR controller that tracks a position reference from 0 to 5 units with fixed cost matrices Q and R. Includes real-time position and control-effort plots.
- **`LQR_1.m`** — Extended version with adaptive cost tuning (Q and R vary with system state), variable damping, random external force disturbances, and tracking accuracy metrics (MAE, RMSE, maximum deviation).

### Deep CNN Letter Classifier (`DCNN.m`)
A convolutional neural network trained on the MATLAB `lettersTrainSet` dataset for handwritten letter classification. Uses a single conv-relu-pool stack followed by a fully connected softmax layer, trained with SGD for 30 epochs.

## Requirements
- MATLAB (tested on MATLAB Online)
- Control System Toolbox (for `lqr`)
- Deep Learning Toolbox (for `feedforwardnet`, `trainNetwork`)

## Usage
Open any script in MATLAB and run it directly. Each file is self-contained — no additional setup is needed beyond having the required toolboxes installed.

## Purpose
These experiments were developed to build practical understanding of chaotic systems, state-space modeling, and optimal control methods, with applications toward robotics and physics-based modeling.
