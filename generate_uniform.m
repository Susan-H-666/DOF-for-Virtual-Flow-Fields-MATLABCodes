function [p_position, dt] = generate_uniform(r_0, r_f, N_r, N_th, v)
% Initialize the position matrix (dimension, time, theta) in polar
% coordinates
p_position = zeros(N_th, N_r, 2); % (N_th, N_r, xy)
% Calculate the position of each element
dtheta = 2 * pi / N_th;
p_theta = 0:dtheta:(2*pi - dtheta);

dr = (r_f - r_0) / (N_r-1);
p_r = r_0:dr:r_f;
dt = abs(dr/v);

for i = 1:N_th % Theta loop (number of infinitesimal elements)
    for j = 1:N_r % Radius loop (number of moments dt)
        p_position(i,j,1) = p_r(j) * cos(p_theta(i));
        p_position(i,j,2) = p_r(j) * sin(p_theta(i));
    end
end

% plot(p_position(1,:,1), p_position(1,:,2))
% save('straight_position.mat', "p_position")
