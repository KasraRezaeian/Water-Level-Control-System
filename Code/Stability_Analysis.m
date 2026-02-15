%% System Def
num = 0.8;
den = [4 1];       
Gs = tf(num, den);
%% Pole-Zero Map
pzmap(Gs);
title('Pole-Zero Map');
grid on;
