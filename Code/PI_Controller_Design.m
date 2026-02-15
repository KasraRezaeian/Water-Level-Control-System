clc;
clear;
close all;
%% System Def
num = 0.8;
den = [4 1];
Gs = tf(num, den);
%% PI Controller
K = 12;
T = 1;
Cs = K * tf([T 1], [T 0]);
%% Open-loop system
Gol = series(Cs, Gs);
%% Closed-loop system 
Gcl = feedback(Gol, 1);
%% Step response
figure(1);
step(Gcl);
grid on;
title('Step Response of Closed-Loop System with PI Controller');
xlabel('Time (s)');
ylabel('Output');
%% Step response characteristics
info = stepinfo(Gcl);
disp('Step Response Characteristics:');
disp(info);
%% Bode and Nyquist Diagram
figure(2);
margin(Gcl);
grid on;

figure(3);
nyquist(Gcl);
grid on;