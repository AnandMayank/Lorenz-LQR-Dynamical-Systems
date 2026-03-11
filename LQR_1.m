
clc; clear; close all;

% Simulation parameters
dt = 0.05;  % Time step (50 ms)
T = 20;  % Total simulation time (20 seconds)
N = T/dt;  % Number of time steps

% Initialize system state [position; velocity]
x = [0; 0];  % Initial [Position; Velocity]

% Initialize LQR control input
u = 0;
x_history = zeros(2, N);
u_history = zeros(1, N);
force_disturbance = zeros(1, N);

% Define cost matrices (varying dynamically)
Q_base = [10 0; 0 1];  % Baseline cost for position/velocity
R_base = 0.1;  % Baseline control effort cost

% Target trajectory (dynamic movement goal)
x_target = linspace(0, 5, N);
x_dot_target = gradient(x_target) / dt;

% Real-time simulation loop
for i = 1:N
    % Introduce external force disturbance at random times
    if mod(i, 50) == 0  % Every few seconds, apply a force
        force_disturbance(i) = 2 * randn();  % Simulated random push
    end
    
    % Update system dynamics based on velocity (simulating real robot behavior)
    damping = 0.05 + 0.01 * abs(x(2));  % Variable damping based on speed
    A = [0 1; 0 -damping];  % Real-time dynamics update
    B = [0; 1];  % Control input matrix

    % Adjust cost matrices in real-time (e.g., prioritize velocity at high speeds)
    Q = Q_base + [0 0; 0 abs(x(2)) * 5];  
    R = R_base + 0.05 * abs(x(2));

    % Compute LQR Gain for the current state
    K = lqr(A, B, Q, R);

    % Define system state error relative to target
    error_state = x - [x_target(i); x_dot_target(i)];

    % Compute LQR control force
    u = -K * error_state + force_disturbance(i);

    % Apply force (Euler integration for real-time effect)
    x_dot = A * x + B * u;
    x = x + x_dot * dt;

    % Store history
    x_history(:, i) = x;
    u_history(i) = u;

    % Real-time plotting
    clf;
    subplot(3,1,1);
    plot(x_target(1:i), 'b', 'LineWidth', 2); hold on;
    plot(x_history(1,1:i), 'r', 'LineWidth', 2);
    legend('Target Position', 'LQR Position');
    xlabel('Time Steps'); ylabel('Position');
    title('Real-Time LQR-Controlled Arm Position');
    grid on;

    subplot(3,1,2);
    plot(u_history(1:i), 'g', 'LineWidth', 2);
    xlabel('Time Steps'); ylabel('Control Force');
    title('LQR Control Input');
    grid on;

    subplot(3,1,3);
    plot(force_disturbance(1:i), 'm', 'LineWidth', 2);
    xlabel('Time Steps'); ylabel('External Disturbance');
    title('Simulated External Force Disturbance');
    grid on;

    % Compute Accuracy Metrics
pos_actual = x_history(1, :);  % Extract actual position over time
pos_target = x_target;  % Target position trajectory

% Calculate Error Metrics
MAE = mean(abs(pos_target - pos_actual));  % Mean Absolute Error
RMSE = sqrt(mean((pos_target - pos_actual).^2));  % Root Mean Squared Error
max_error = max(abs(pos_target - pos_actual));  % Maximum deviation
tracking_accuracy = 100 * (1 - MAE / max(pos_target));  % Accuracy %

% Display Results
fprintf('Trajectory Tracking Accuracy: %.2f%%\n', tracking_accuracy);
fprintf('Mean Absolute Error (MAE): %.4f\n', MAE);
fprintf('Root Mean Squared Error (RMSE): %.4f\n', RMSE);
fprintf('Maximum Deviation: %.4f units\n', max_error);

% Plot Accuracy Metrics
figure;
plot(abs(pos_target - pos_actual), 'k', 'LineWidth', 2);
xlabel('Time Steps'); ylabel('Error (Deviation)');
title('Trajectory Tracking Error Over Time');
grid on;


    pause(0.01);  % Simulate real-time execution
end
