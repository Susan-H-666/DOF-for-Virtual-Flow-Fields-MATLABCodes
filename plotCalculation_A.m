clear

% Initilization
r_0 = 11;
r_f = 1;
% The simulation for spiral field B takes 2.3979s
t_max = 2.3979;
v = (r_0 - r_f)/t_max;
% Set dt the same as the simulations for spiral field B: dt=0.0001s
N_r = 23980;
% N_r = 5000;
N_th = 1000;
% The mass of the cross section (kg)
mass = 1;
% The coefficient of resistance (1/m)
mu = 0.5;

% Generate the field
[p_position, dt] = generate_uniform(r_0, r_f, N_r, N_th, v);

[p_velocity, p_speed, ris_loss, kine_change, total_work,...
    average_length, dof] = calculate_dof(p_position, dt, mu, mass);

% Plot figures
disp('Plotting relative figures...')
set(0,'defaultfigurecolor','w')
% Plot the density and velocity distribution map
figs(1) = figure(1);
figs(2) = figure(2);
sim_ani = figure(3);
plot_density_map(p_position, p_velocity, r_0, true, 0.5, figs(1))
% Plot the trajectories
plot_trajectories(p_position, p_speed, figs(2))
% Show the simulation animation
plot_simulation(p_position, p_speed, sim_ani)

% Save data
save("data/Field_A_straight_uniform.mat","p_position","p_velocity",...
    "p_speed","dt","t_max","average_length","ris_loss","kine_change",...
    "total_work","dof");
savefig(figs,"figs/Field_A_figs.fig")
