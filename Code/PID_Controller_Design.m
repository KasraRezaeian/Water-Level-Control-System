clc;
clear;
close all;
%% System Def
num = 0.8;
den = [4 1];
Gs = tf(num, den);
%% PID Controller
Kp = 10;
Ki = 14.06;
Kd = 1.25;
C_pid = pid(Kp, Ki, Kd);
%% Closed-loop system 
T_cl = feedback(C_pid*Gs, 1);
%% Step response
figure(1);
step(T_cl);
grid on;
title('Step Response of Closed-Loop System with PID Controller');
xlabel('Time (s)');
ylabel('Output');
%% Step response characteristics
info = stepinfo(T_cl);
disp('Step Response Characteristics:');
disp(info);
%% Bode and Nyquist Diagram
figure(2);
margin(T_cl);
grid on;

figure(3);
nyquist(T_cl);
grid on;