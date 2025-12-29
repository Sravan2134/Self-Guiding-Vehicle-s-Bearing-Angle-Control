clear 
clc
close all

%Controller
num1=[0.55 1]
den1=[0.362 1]
comp=tf(num1,den1)

%Steering
num2=[500]
den2=[1 10 50]
s=tf(num2,den2)

%Vehicle Dynamics
num3=[1]
den3=[1 5 0]
v=tf(num3,den3)

a=s*v
y=tf(a)
z=series(y,comp)
[~, PM] = margin(z);
fprintf('Phase Margin: %.2f degrees\n',PM);
controlSystemDesigner()