function plot_density_map(p_position, p_velocity, r_0, has_bar, scale, fig)

N_th = size(p_position,1);
N_r = size(p_position,2);
disp('Plotting the field ...')

% Density Field
disp('Generating density matrix...')
backRow = 0;
tic;
rho = zeros(N_th, N_r);
for i = 1:N_th
    for j = 1:N_r
        rho(i, j) = r_0/vecnorm(p_position(i,j,:),2,3);
    end

    % Show the progress
    elapsed = toc;
    est_total = elapsed / i * N_th;
    fprintf(repmat('\b', 1, backRow));
    newStr = sprintf('%.1f%% completed. Estimated remaining time: %.2f s',...
        i/N_th*100, est_total - elapsed);
    backRow = length(newStr)+1;
    disp(newStr)
end

p_position_x = p_position(:,:,1);
p_position_y = p_position(:,:,2);

X0 = p_position_x(:);
Y0 = p_position_y(:);
Z0= rho(:);

clf(fig); % Clear figure contents
ax = axes(fig); % Get or create axes in specified figure
figure(fig)

% Plot density points in specified axes
scatter3(ax, X0, Y0, Z0, 1, Z0);
hold(ax, 'on');
axis(ax, 'equal');
grid(ax, 'off');

% Set the colormap
colormap(ax, 'sky');
if has_bar
    colorbar(ax, 'eastoutside');
    c = colorbar(ax);
    c.Label.String = 'Density';
    c.Ticks = [1,10.99];
    c.TickLabels = {'Low', 'High'};
end

% Velocity Field
p_position(:,end,:) = [];
leap_th = ceil(N_th/40);
leap_r = ceil(N_r/10);
leap = leap_r * leap_th;
p_position_x = p_position(:,:,1);
X0 = p_position_x(:);

sizeX = ceil(size(X0,1)/leap);
X = zeros(1,sizeX);
Y = zeros(1,sizeX);
U = zeros(1,sizeX);
V = zeros(1,sizeX);
i = 1;

% Sample
disp('Generating velocity matrix...')
for p = 1:leap_th:N_th
    for q = 1:leap_r:N_r
        X(i) = p_position(p,q,1);
        Y(i) = p_position(p,q,2);
        U(i) = p_velocity(p,q,1);
        V(i) = p_velocity(p,q,2);
        i = i+1;
    end
end

q3 = quiver3(ax, X, Y, max(Z0)*ones(size(X)), U, V,...
    zeros(size(X)),scale,'Color','#003300','LineWidth',0.7);
xlim(ax, [-12, 15]);

legend(ax, q3,'Velocity',"Location","northeast","EdgeColor",'none');
set(ax,'xtick',[],'ytick',[],'xcolor','w','ycolor','w');
set(ax,'FontName','Times New Roman','FontSize',16);
view(ax, 2);
