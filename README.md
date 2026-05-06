# Dynamic Simulation and Safety-Constrained Optimization of a Non-Isothermal Batch Reactor

## Overview

This project presents a comprehensive simulation and analysis framework for a non-isothermal batch reactor using MATLAB. The model incorporates coupled mass and energy balances with temperature-dependent kinetics, enabling the study of reactor behavior under varying operating conditions.

The system is further extended with safety analysis, optimization, and a machine learning-based predictive module to identify potential thermal runaway scenarios.



## Objectives

* Develop a dynamic simulation of a non-isothermal batch reactor
* Analyze thermal behavior under different operating conditions
* Detect and evaluate thermal runaway risks
* Perform safety-constrained optimization of reactor parameters
* Integrate machine learning for predictive safety assessment
* Build an interactive GUI for real-time simulation and analysis



## Model Description

### Reaction System

A single irreversible reaction is considered:
A → B

The model supports:
* First-order kinetics
* Second-order kinetics



### Governing Equations

#### Mass Balance

dC<sub>A</sub>/dt = r<sub>A</sub>

#### Energy Balance

dT/dt = [(-ΔH · r<sub>A</sub>)/(ρC<sub>p</sub>)] + [UA(T<sub>c</sub> − T)/(ρC<sub>p</sub>V)]

#### Arrhenius Equation

k = k₀ exp(-E/RT)



## Features

### 1. Numerical Solver

* Custom implementation of Runge-Kutta (RK4) method
* Solves coupled nonlinear ODEs

### 2. Dynamic Simulation

* Time evolution of concentration and temperature
* Temperature-dependent reaction kinetics

### 3. Safety Analysis

* Thermal runaway detection (temperature threshold)
* Maximum temperature tracking
* Classification of operating regimes (safe / warning / runaway)

### 4. Parametric Study

* Effect of heat transfer coefficient (UA)
* Effect of initial temperature (T₀)
* Sensitivity to activation energy

### 5. Optimization

* Identifies optimal UA for maximum safe conversion
* Ensures no thermal runaway during operation

### 6. Machine Learning Integration

* SVM-based classifier for runaway prediction
* Trained on simulated dataset
* Provides instant safety assessment

### 7. Interactive GUI

* Built using MATLAB App Designer (`reactor.mlapp`)
* Real-time simulation using sliders
* Separate simulation and ML prediction outputs
* Visual indication of safety limits



## File Structure

* reactor_model.m  
  Core simulation engine (main custom reactor model)
* reactor_rk4.m  
  Custom RK4 solver implementation
* reactor_param.m  
  Defines reactor parameters and constants
* reactor_safe.m  
  Implements safety checks and runaway detection
* model_conversion.m  
  Calculates conversion and performance metrics
* model_optimise.m  
  Performs safety-constrained optimization
* train_ml_model.m  
  Generates dataset and trains ML model
* ml_model.mat  
  Saved trained ML model
* reactor.mlapp  
  Interactive GUI for simulation and prediction



## How to Run

1. Run `reactor_model.m` to simulate reactor behavior
2. Run `model_optimise.m` to determine optimal operating conditions
3. Run `train_ml_model.m` to train the ML model (only once)
4. Open `reactor.mlapp` and click "Run" to launch the GUI



## Key Results

* Identification of safe and unsafe operating regimes
* Visualization of thermal runaway behavior
* Optimal cooling parameter selection for maximum conversion
* ML model capable of predicting runaway conditions from operating parameters



## Applications

* Chemical reactor design and safety analysis
* Process optimization under thermal constraints
* Early-stage digital twin development
* Educational tool for reaction engineering and process dynamics



## Future Scope

* Extension to multi-reaction systems
* Integration with industrial simulators (e.g., Aspen Plus, DWSIM)
* Advanced control strategies (PID / MPC)
* Deep learning-based prediction models

