function plot_simulation(p_position, p_speed, fig)
% Initialization
rs = 0.2;
pos1 = [-11 -11 22 22];
pos2 = [-1 -1 2 2];
N_th = size(p_position,1);
N_r = size(p_position,2);
leap_th = round(N_th/20);
leap_r = round(N_r/100);

clf(fig); % Clear figure contents
ax = axes(fig); % Get or create axes in specified figure
figure(fig); % Activate specified figure window
drawnow; % Ensure all pending graphics operations are completed
disp('Generating the animation ...')

% Draw the simulation animation
for k=2:leap_r:N_r % Animation time loop
    hold(ax, 'on');
    colormap(ax, 'cool');
    axis(ax, 'equal');
    
    % 在指定坐标区绘制图形元素
    rectangle(ax, 'Position', pos1, 'Curvature', [1 1]);
    rectangle(ax, 'Position', pos2, 'Curvature', [1 1]);
    
    positions = zeros(k,2);
    speeds = zeros(k,1);
    
    for i=1:leap_th:N_th % Theta loop (number of infinitesimal elements)
        for j = 2:k % Radius loop (number of moments dt)
            positions(j,:) = p_position(i,j,:);
            speeds(j) = round(p_speed(i,j-1),10);
        end
        scatter(ax, positions(2:end,1), positions(2:end,2), 5, speeds(2:end), 'filled');
        fill_r(ax, p_position(i,k,1:2), rs, '#EDB120', 1, 1); % 假设fill_r是自定义函数
    end
    
    xlabel(ax, 'X/m');
    ylabel(ax, 'Y/m');
    set(ax, 'FontSize', 16, 'Fontname', 'Times New Roman');
    pause(0.005);
    hold(ax, 'off');
    plot(ax, 0, 0);
end
