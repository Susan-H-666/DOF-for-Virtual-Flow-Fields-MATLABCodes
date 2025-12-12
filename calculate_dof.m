function [p_velocity, p_speed, ris_loss, kine_change, total_work,...
    average_length, dof] = calculate_dof(p_position, dt, mu, mass)
N_th = size(p_position,1);
N_r = size(p_position,2);
p_velocity = zeros(N_th,N_r-1,2);
p_acceleration = zeros(N_th,N_r-2,2);

p_force = zeros(N_th,N_r-2,2);
p_driswork = zeros(N_th,N_r-1);
p_dwork = zeros(N_th,N_r-2);
p_dkine = zeros(1,N_th);

% The mass of each element
dm = mass/(N_th);

% The velocity and speed of each element(1:N_th-1)
disp('Generating velocities...')
for j = 1:N_r-1
    p_velocity(:,j,:) = (p_position(:,j+1,:) - p_position(:,j,:))./ dt;
end
fprintf('\n')
p_speed = vecnorm(p_velocity,2,3);
p_resistance = dm*mu*repmat(p_speed,1,1,2).*p_velocity;

% The acceleration and external force of each element(1:N_th-2)
disp('Generating acceleration and forces...')
backRow = 0;
tic;
for i = 1:N_th
    for j = 1:N_r-2
        p_acceleration(:,j,:) = (p_velocity(:,j+1,:) - p_velocity(:,j,:))./dt;
        p_force(:,j,:) = dm.*p_acceleration(:,j,:) + p_resistance(:,j,:);

        p_dwork(i,j) = dot(p_force(i,j,:),p_velocity(i,j,:)) * dt;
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
fprintf('\n')

% Total external energy input calculated with infinitesimal method
% total_work = sum(p_dwork,'all')


% Calculate through energy conservation theory
disp('Calculating energy...')
backRow = 0;
tic;
for i = 1:N_th
    p_dkine(i) =0.5 * dm * (p_speed(i,end).^2 - p_speed(i,1).^2);
    for j = 1:N_r-1
        p_driswork(i,j) = dot(p_resistance(i,j,:),p_velocity(i,j,:)) * dt;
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
fprintf('\n')

% Total resistance loss (J)
ris_loss = sum(p_driswork,'all')

% Total kinetic energy change (J)
kine_change = sum(p_dkine)

% Total external energy input calcualted with energy conservation (J) 
total_work = sum(p_dkine) + sum(p_driswork,'all')

% Calculate the length of the curve
diff_length = cat(1,diff(p_position,1,1),...
    p_position(1,:,:)-p_position(end,:,:));

diff_length_norm = squeeze(vecnorm(diff_length,2,3));
total_length = sum(diff_length_norm,1);
average_length = mean(total_length(:,2:end))

% Calculate the degree of flowability
dof = average_length / total_work


