# Virtual Flow Fields Analysis Code

This repository contains the MATLAB code accompanying the paper **"A Degree of Flowability for Virtual Flow Fields"** ([IEEE Xplore link](https://ieeexplore.ieee.org/document/11208649)).

## Code Overview

The repository includes three main MATLAB scripts:

1. `plotCalculation_A.m` - Analyzes and visualizes virtual flow field A
2. `plotCalculation_B.m` - Analyzes and visualizes virtual flow field B
3. `plotCalculation_C.m` - Analyzes and visualizes virtual flow field C

Each script will:
- Plot the density velocity distribution
- Plot trajectories of infinitesimal elements
- Generate simulation animations of elements' motion

## Usage Notes

### Version Compatibility
- The Simulink file `changing_field.slx` was created using Simulink 25.2/R2025b
- If your MATLAB Simulink version is earlier than this:
  - Use a compatible version file (e.g., `changing_field_R2021b.slx`)
  - Modify the file references in `plotCalculation_B.m` and `plotCalculation_C.m` accordingly

### Computation Considerations
1. **Computation Time**: 
   - The simulations and computations are time-consuming. Please be patient during execution.
   
2. **Precision Adjustment**:
   - To reduce simulation time (at the cost of precision):
     - Decrease the parameters `N_r` and `N_th`
     - Increase the simulation step size in `changing_field.slx`

3. **Version Variations**:
   - Some computational results may differ from the tables in the paper depending on your MATLAB version
   - Differences may be more pronounced between major MATLAB releases

4. **Figure Handling**:
   - Do not close figure windows before drawing processes complete
   - Premature closure may cause plotting errors

## Getting Started

1. Clone or download this repository
2. Run any of the three main scripts in MATLAB:
   - `plotCalculation_A.m`
   - `plotCalculation_B.m`
   - `plotCalculation_C.m`

## Dependencies

- MATLAB (version may affect results)
- Simulink (for `changing_field.slx`)