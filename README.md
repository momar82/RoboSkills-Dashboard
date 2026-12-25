# 🎛️ RoboSkills Dashboard V0.2 — Standalone Robotics Setup & Control Software

**100% Standalone Desktop & Browser Robotics Control Console for AMR Platform (Kit 70211 Compatible) (Kit 70211) — No VS Code Required**


> **⚖️ Independent Open-Source Educational Project (Trademark & IP Notice):**  
> **RoboSkills Studio** is an independent, unofficial open-source educational robotics platform. It is **not** affiliated with, endorsed by, or sponsored by **Studica Limited** or **WorldSkills International**. All product names, SKUs (e.g., Kit `70211`), and trademarks (`Studica®`, `WorldSkills®`) belong to their respective owners and are referenced solely for factual hardware compatibility.  
> **100% Original Assets & Bring-Your-Own-CAD (BYO-CAD):** All bundled 3D WebGL robot models and schematic images are 100% original procedural graphics—zero proprietary CAD meshes or copyrighted vendor photos are redistributed. Users who legally download official STEP files locally can import them privately via `tools/import_local_step.py`.

[![Version](https://img.shields.io/badge/Dashboard-V0.2.0-0284c7?style=for-the-badge)](VERSION)
[![Robots](https://img.shields.io/badge/Robot_Presets-9_Presets_%2B_Custom-f97316?style=for-the-badge)](docs/tutorials/DASHBOARD_INSTALL_AND_USER_TUTORIAL.md)
[![Kit](https://img.shields.io/badge/Kit_70211-12_Custom_Categories-10b981?style=for-the-badge)](docs/tutorials/DASHBOARD_INSTALL_AND_USER_TUTORIAL.md)
[![ROS2](https://img.shields.io/badge/ROS_2-Humble_%2B_CycloneDDS-7c3aed?style=for-the-badge)](docs/tutorials/DASHBOARD_INSTALL_AND_USER_TUTORIAL.md)

> **🌐 Interactive Home Page:** https://momar82.github.io/RoboSkills-Dashboard/  
> **🛠️ Companion 3D Building Instructions Software:** https://github.com/momar82/RoboSkills-3D-Builder  
> **🚀 Unified VS Code Extension Studio:** https://github.com/momar82/RoboSkillsClub

---

## ✨ Key Capabilities

1. **🎯 Robot-First Preset Selector (9 Modular AMR Robots + Custom Robot):** Select any of the 9 WorldSkills/Studica robots on launch to auto-preset kinematics (`2wd_diff`, `4wd_diff`, `4wd_mecanum`, `4wd_xdrive`, `3wd_omni`), dimensions, motors, wheels, gears, Titan CAN IDs, dual T-Mini LiDARs, 3D camera, and VMX GPIO.
2. **⚙️ Complete Kit 70211 & Custom Hardware Configurator:** Pick compatible with **Kit 70211** parts (all 5 Maverick DC Motors `75001-192`..`995`, 5 Wheels, Bevel/Spur/Chain/GT2 Gears, Titan, VMX2, Power, LiDAR, Camera, Parsec/Ultrasonic/IR/Cobra/Limit Sensors, Smart Servos & Encoders) OR enter **Custom Parameters** for any part.
3. **🔌 Zero-Internet Laptop & VMX2 Robot Provisioning:** mDNS/ARP auto-discovery, SSH + OS Keyring credentials, UTC clock sync, CycloneDDS Ethernet (`172.22.11.2`) ↔ Competition Hotspot (`10.12.34.2`) profiles, and backup-first Robot Clean & Fresh Setup Wizard.
4. **🎓 Beginner Student Cockpit + 11-Tab Engineering Pro Console:** Clickable Digital Twin SVG, Turtle/Normal/Fast hold-to-drive WASD & Gamepad, persistent red **E-STOP**, bounded Titan bench motor tester, Full Automated VMX GPIO Readback Test Suite, 4-pane Live Sensor Monitor, 2D SLAM + Nav2, Laptop-Offloaded 3D VSLAM, ROS 2 Diagnostics Export, and `roboskills_api` Python SDK.

---

## ⚡ 1-Click Standalone Launch

| OS | Command / Action |
| :--- | :--- |
| **Ubuntu 22.04 (Student Laptop)** | `git clone https://github.com/momar82/RoboSkills-Dashboard.git && cd RoboSkills-Dashboard && bash install_desktop_app.sh && bash launch_dashboard.sh` |
| **macOS** | Clone repo and double-click **`launch_dashboard.command`** |
| **Windows 10/11** | Clone repo and double-click **`launch_dashboard.bat`** |

---

## 📘 Step-by-Step Visual Tutorial (Strictly 2 Steps Per Screen)

![Dashboard Tutorial Preview](docs/tutorials/images/dash_screen_02.png)

- **[Open Complete 6-Screen (12-Step) Standalone Dashboard Tutorial →](docs/tutorials/DASHBOARD_INSTALL_AND_USER_TUTORIAL.md)**
