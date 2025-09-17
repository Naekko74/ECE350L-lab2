% Lab 2
% Arhaan Muhammad

% 2-1
x = ones(1,4);

nx = 1:4;

stem(nx, x, 'filled')
xlabel('n')
ylabel('x[n]')
title('Discrete-Time Signal x[n]')
grid on

% 2-2
h = ones(1,5);

nh = 1:5;

figure
stem(nh, h, 'filled')
xlabel('n')
ylabel('h[n]')
title('Impulse Response h[n]')
grid on

% 2-3

y = conv(x, h);

disp('y = ');
disp(y)
disp(['Length of y = ', num2str(length(y))])

ny = (1:length(y));
figure
stem(ny, y, 'filled')
xlabel('n')
ylabel('y[n]')
title('Convolution Result y[n] = x[n] * h[n]')
grid on

% 2-6

ny = 2:9;        % independent variable axis, first=2, last=9

figure
stem(ny, y, 'filled')
xlabel('n')
ylabel('y[n]')
title('Convolution of x[n] (Eq 5) and h[n] (Eq 4)')
grid on

% 2-8

% Define x and h with their time indices
nx = -1:2; 
x  = [-2 -1 1 2];

nh = 0:3;
h  = [-1 -1 2 1];

% Call function
[y, ny] = my_discr_conv(x, nx, h, nh);

figure

subplot(3,1,1)
stem(nx, x, 'filled')
xlabel('n'); ylabel('x[n]')
title('Input Signal x[n] (Eq 2)')
grid on

subplot(3,1,2)
stem(nh, h, 'filled')
xlabel('n'); ylabel('h[n]')
title('Impulse Response h[n] (Eq 3)')
grid on

subplot(3,1,3)
stem(ny, y, 'filled')
xlabel('n'); ylabel('y[n]')
title('Convolution Output y[n] = x[n] * h[n]')
grid on

% 4-1

t = -2:0.1:8;   % time from -2 to 8 in steps of 0.1

function y = my_unit_step(t)
    y = double(t >= 0);   % outputs 1 for t>=0, else 0
end

x_t = my_unit_step(t-1) - my_unit_step(t-4);

figure
plot(t, x_t, 'LineWidth', 2)
xlabel('t')
ylabel('x(t)')
title('x(t) = u(t-1) - u(t-4)')
ylim([-0.2 1.2])
grid on

% 4-2

% Define the unit step function (assuming you have my_unit_step from lab 1)
u = @(t) double(t >= 0);  % simple inline unit step function if needed

% Define h(t) = 1 for 1 <= t < 5
h_t = u(t-1) - u(t-5);

% Plot h(t)
figure;
plot(t, h_t, 'LineWidth', 2);
xlabel('t');
ylabel('h(t)');
title('Impulse Response h(t)');
grid on;

% 4-4

dt = 0.1;                                 % time step
t_conv = -4:dt:16;                         % time axis for convolution

y_t = conv(x_t, h_t) * dt;   % multiply by dt for continuous-time approximation

figure;
plot(t_conv, y_t, 'LineWidth', 2);
xlabel('t');
ylabel('y(t)');
title('Convolution y(t) = x(t) * h(t)');
grid on;

% 4-5

dt = 0.1;   % spacing of elements in t

y_t_scaled = y_t * dt;  % multiply by rectangle width

figure;
plot(t_conv, y_t_scaled, 'LineWidth', 2);
xlabel('t');
ylabel('y(t) (scaled)');
title('Convolution y(t) scaled by Δt');
grid on;

% 4-6

t = -2:0.1:8;
x_t = my_unit_step(t-1) - my_unit_step(t-4);
h_t = my_unit_step(t-1) - my_unit_step(t-5);

[y_t, t_y] = my_cont_conv(x_t, h_t, t);

% Plot results
figure;
plot(t_y, y_t, 'LineWidth', 2);
xlabel('t');
ylabel('y(t)');
title('Continuous-time Convolution using my\_cont\_conv');
grid on;