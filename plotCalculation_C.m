clear

% Initilization
r_0 = 11;
r_f = 1;
N_th = 1000;
dtheta = 2 * pi / N_th;
p_theta = 0:dtheta:(2*pi - dtheta);
p_position = [];
A_ctrl = [-0.8,0.6;-0.6,-0.8];
% The mass of the cross section (kg)
mass = 1;
% The coefficient of friction (1/m)
mu = 0.5;

% Conduct simulations to generate the field
disp('Simulating for a changing field...')
backRow = 0;
tic;
for i = 1:N_th
    p_pos = zeros(2,1);
    p_pos(1) = r_0 * cos(p_theta(i));
    p_pos(2) = r_0 * sin(p_theta(i));
    out = sim("changing_field.slx");
    p_position(i,:,:) = out.simout; % (N_th, N_r, xy)

    % Show the progress
    elapsed = toc;
    est_total = elapsed / i * N_th;
    fprintf(repmat('\b', 1, backRow));
    newStr = sprintf('%.1f%% completed, Estimated remaining time: %.2f s',...
        i/N_th*100, est_total - elapsed);
    backRow = length(newStr)+1;
    disp(newStr)
end
fprintf('\n')

% Calculate the DOF results
dt = mean(diff(out.tout));
t_max = out.tout(end)
[p_velocity, p_speed, ris_loss, kine_change, total_work,...
    average_length, dof] = calculate_dof(p_position, dt, mu, mass);

% Plot figures
disp('Plotting relative figures...')
set(0,'defaultfigurecolor','w')
% Plot the density and velocity distribution map
figs(1) = figure(1);
figs(2) = figure(2);
sim_ani = figure(3);
plot_density_map(p_position, p_velocity, r_0, true, 1, figs(1))
% Plot the trajectories
plot_trajectories(p_position, p_speed, figs(2))
% Show the simulation animation
plot_simulation(p_position, p_speed, sim_ani)

% Save data
save("data/Field_C_spiral_decelerate.mat","p_position","p_velocity",...
    "p_speed","dt","t_max","average_length","ris_loss","kine_change",...
    "total_work","dof");
savefig(figs,"figs/Field_C_figs.fig")