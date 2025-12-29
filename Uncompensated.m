% clear everything
close all
clear all
clc
num = [4];
den =[1 0.2 0];
G = tf(num, den)
% Plot Frequency Response
%controlSystemDesigner() 
bode(G)