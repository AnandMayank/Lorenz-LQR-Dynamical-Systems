clc; clear; close all;

% Define system dynamics (prismatic arm movement)
A = [0 1; 0 -0.1];  % Example state transition matrix
B = [0; 1];  % Control input matrix
Q = [10 0; 0 1];  % State cost matrix (adjust to tune response)
R = 0.1;  % Control effort cost matrix

% Compute LQR Gain
K = lqr(A, B, Q, R);

% Simulation parameters
dt = 0.05;  % Time step (50 ms)
T = 10;  % Total simulation time (10 seconds)
N = T/dt;  % Number of steps

% Define trajectory (move from x=0 to x=5 smoothly)
x_target = linspace(0, 5, N);
x_dot_target = gradient(x_target) / dt;  % Compute velocity

% Initialize state and control input
x = [0; 0];  % Initial [Position; Velocity]
u = 0;  % Control input (force)
x_history = zeros(2, N);
u_history = zeros(1, N);

% Simulation loop
for i = 1:N
    % Define error state relative to target
    error_state = x - [x_target(i); x_dot_target(i)];
    
    % Compute control force using LQR
    u = -K * error_state;
    
    % Apply force (Euler integration for simulation)
    x_dot = A * x + B * u;
    x = x + x_dot * dt;
    
    % Store history
    x_history(:, i) = x;
    u_history(i) = u;
    
    % Real-time plotting
    clf;
    subplot(2,1,1);
    plot(x_target(1:i), 'b', 'LineWidth', 2); hold on;
    plot(x_history(1,1:i), 'r', 'LineWidth', 2);
    legend('Target Position', 'LQR-Controlled Position');
    xlabel('Time Steps'); ylabel('Position');
    title('Stretch Arm Trajectory with LQR Control');
    grid on;
    
    subplot(2,1,2);
    plot(u_history(1:i), 'g', 'LineWidth', 2);
    xlabel('Time Steps'); ylabel('Control Force');
    title('LQR Control Input');
    grid on;
    
    pause(0.01);  % Simulate real-time execution
end
