% MATLAB Kinematic Coordinate Frame Verification Setup Script
clear; clc;
format long;

% Prompt User for Active Joint Angles in Degrees
theta1_deg = input('Enter Joint Angle 1 (\theta_1) in degrees: ');
theta2_deg = input('Enter Joint Angle 2 (\theta_2) in degrees: ');

% Parse Coordinate Constraints into Radian Systems
t1 = deg2rad(theta1_deg);
t2 = deg2rad(theta2_deg);

fprintf('\n=== COMPUTING HOMOGENEOUS MATRIX MAPS ===\n');

% Frame 0 to Frame 1 Spatial Transformation Link Properties
H1_0 = [cos(t1), -sin(t1), 0, 6.0*cos(t1);
        sin(t1),  cos(t1), 0, 6.0*sin(t1);
        0,        0,       1, 6.0;
        0,        0,       0, 1];

% Frame 1 to Frame 2 Spatial Transformation Link Properties
H2_1 = [cos(t2), -sin(t2), 0, 5.5*cos(t2);
        sin(t2),  cos(t2), 0, 5.5*sin(t2);
        0,        0,       1, 6.0;
        0,        0,       0, 1];

% Compute Final End-Effector Spatial Mapping Properties Matrix Block
H2_0 = H1_0 * H2_1;

disp('Composite Homogeneous Transformation Matrix (H2_0):');
disp(H2_0);

% Extract Decoded End Effector Position Output Arrays
X_pos = H2_0(1,4);
Y_pos = H2_0(2,4);
Z_pos = H2_0(3,4);

fprintf('Calculated Cartesian Space Coordinates:\n');
fprintf('X: %f\nY: %f\nZ: %f\n', X_pos, Y_pos, Z_pos);
