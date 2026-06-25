# Robotic Arm Kinematics & Coordinate Verification

An analytical mathematics and simulation package written in MATLAB to compute and verify the **Forward Kinematics** and **Inverse Kinematics (IK)** for an articulated multi-degree-of-freedom mechanical robot tracking Cartesian spaces.

---

## Technical Features Included

- **Homogeneous Transformation Matrices**: Generates composite rotation and translation operations ($H_1^0, H_2^1$) mapping successive joints back to world space frames.
- **Trigonometric Coordinate Tracking**: Models trigonometric vector closures to extract analytical inverse coordinate equations from target $(x, y, z)$ position maps.
- **Verification Matrices**: Compares manual structural coordinate equations directly with numerical matrix solvers in MATLAB across distinct angular constraints (e.g., $\theta_1 = 25^\circ, \theta_2 = 40^\circ$).

---

## Workspace Setup

### Need
To open, inspect, or execute the kinematic matrix scripts locally within a computing environment to check geometric link transformations.

### Execution
1. Open your native terminal and clone down the local project repository path:
   ```bash
   git clone [https://github.com/som-anshu/robotic-arm-kinematics.git](https://github.com/som-anshu/robotic-arm-kinematics.git)
   cd robotic-arm-kinematics
