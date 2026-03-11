function dx = loren(~,x,Beta)
    dx = [
        Beta(1)*(x(2)-x(1));
        x(1)*(Beta(2)-x(3))-x(2);
        x(1)*x(2)-Beta(3)*x(3);
    ];
end

% Lorenz parameters
Beta = [10; 28; 8/3]; 

% Initial condition
x0 = [0; 1; 20]; 

% Time span
dt = 0.001;
tspan = 0:dt:50; 

% Solver options
options = odeset('RelTol',1e-12,'AbsTol',1e-12*ones(1,3));

% Solve ODE
[t,x] = ode45(@(t,x) loren(t,x,Beta), tspan, x0, options);

% Plot results
plot3(x(:,1),x(:,2),x(:,3));
xlabel('X'); ylabel('Y'); zlabel('Z');
grid on;
title('Lorenz Attractor');
