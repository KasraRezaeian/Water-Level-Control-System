clc;
clear;
close all;
%% System Def
num = 0.8;
den = [4 1];       
Gs = tf(num, den);
%% Bode Diagram
figure(1)
bode(Gs);
grid on
%% Phase & Gain Margins
figure(2)
margin(Gs);
grid on;
%% Nyquist Diagram
figure(3)
nyquist(Gs);
title('Nyquist Diagram');
grid on;
