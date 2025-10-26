clear all; %clear memory
clc; %clear command window
clf; %clear any figures

R = 3;
h = linspace(0, 2 * R, 100);

V = pi * h.^2.*(R - h / 3);

plot(h, V)
xlabel('Height of liquid')
ylabel('Volume of liquid')
title('Height vs Volume of Liquid')