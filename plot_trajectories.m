function plot_trajectories(p_position, p_speed, fig)

% Initializations

rs = 0.4;
pos1 = [-11 -11 22 22];
pos2 = [-1 -1 2 2];
N_th = size(p_position,1);
N_r = size(p_position,2);
positions = zeros(N_r,2); 
speeds = zeros(N_r,1);
leap_th = round(N_th/20);
disp('Plotting the trajectories ...')

clf(fig); % Clear figure contents
ax = axes(fig); % Get or create axes in specified figure
figure(fig); % Activate specified figure window

% Draw the trajectories
hold(ax, 'on');
for i=1:leap_th:N_th % Theta loop (number of infinitesimal elements)
    for j = 2:N_r % Radius loop (number of moments dt)
        positions(j,:) = p_position(i,j,:);
        speeds(j) = round(p_speed(i,j-1),10);
    end
    scatter(ax, positions(2:end,1), positions(2:end,2), 5, speeds(2:end), "filled");
end


% Set the colorbar
colormap(ax, 'cool');
cb = colorbar(ax, 'eastoutside');
set(cb, 'YTick', 0:1:10);
set(cb, 'YTickLabel', {'1','2','3','4','5','6','7','8','9','10', '11'});
set(cb, 'Limits', [0,10]);
cb.Label.String = 'Speed (m/s)';


% Plot the snapshots
k = 1;
axis(ax, 'equal');
rectangle(ax, 'Position', pos1, 'Curvature', [1 1], 'LineStyle', '--');
rectangle(ax, 'Position', pos2, 'Curvature', [1 1], 'LineStyle', '--');
for i=1:leap_th:N_th
    fill_r(ax, p_position(i,k,1:2), rs, '#EDB120', 1, 1); % Custom function call
end


k = round(N_r*0.3);
for i=1:leap_th:N_th
    fill_r(ax, p_position(i,k,1:2), rs, '#EDB120', 1, 0.5); % Custom function call
end


set(ax, 'xtick', [], 'ytick', [], 'xcolor', 'w', 'ycolor', 'w');
set(ax, 'FontName', 'Times New Roman', 'FontSize', 16);
