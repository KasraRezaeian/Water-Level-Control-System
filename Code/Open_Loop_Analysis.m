%% System Def
num = 0.8;
den = [4 1];       
Gs = tf(num, den);

%% Step Response
figure('Name', 'Step Response (Open-Loop)');
step(Gs); 
title('Step Response (Linear)');
grid on;

%% Impulse Response
figure('Name', 'Impulse Response (Open-Loop)');
impulse(Gs);
title('Impulse Response (Linear)');
grid on;

%% Ramp Response (using lsim)
t = 0:0.1:100;
u_ramp = t;

figure('Name', 'Ramp Response (Open-Loop)');
lsim(Gs, u_ramp, t);
title('Ramp Response (Linear)');
grid on;

%% System Properties
tau = den(1); 
info = stepinfo(Gs);

fprintf('Open-Loop Properties:\n');
fprintf('  Time Constant (tau): %.2f s\n', tau);
fprintf('  Rise Time: %.2f s\n', info.RiseTime);
fprintf('  Settling Time: %.2f s\n', info.SettlingTime);
fprintf('  Steady State Error (Step): Non-zero (Type 0)\n');
