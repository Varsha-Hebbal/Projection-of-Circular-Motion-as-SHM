clc, clearvars, close all

% Parameters
A = 1; % Amplitude
omega = 2 * pi ; % Angular frequency where f=0.5
t = linspace(0, 10, 100000); % Time vector

% Circular motion coordinates
x_circle = A * cos(omega * t); % x-coordinate
y_circle = A * sin(omega * t); % y-coordinate

% Simple harmonic motion 
x_shm = A * cos(omega * t); % (projection on x-axis)
y_shm = A * sin(omega * t); % (projection on y-axis)


% Create figure
figure;
% Plot circular motion
subplot(3, 1, 1);
plot(x_circle, y_circle, '--m', 'LineWidth', 1);
hold on;
plot(0.582914, 0.812534, 'go'); 
hold on;
plot([0 0.582914], [0,0],  '-r'); 
hold on;
plot([0.582914,0.582914], [0 0.812534],  '-c'); 

xlim([-A A]);
ylim([-A A]);
xlabel('X Position (cm)');
ylabel('Y Position (cm)');
title('Circular Motion');
axis equal;
grid on;

% Plot simple harmonic motion
subplot(3, 1, 2);
plot(t, x_shm, '--r', 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Displacement (cm)');
title('SHM (Projection on X-axis)');
grid on;

subplot(3, 1, 3);
plot(t, y_shm, '--c', 'LineWidth', 2);
xlabel('Time (s)');
ylabel('Displacement (cm)');
title('SHM (Projection on Y-axis)');
grid on;

