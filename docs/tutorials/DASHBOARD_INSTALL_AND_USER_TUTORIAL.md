# 📘 RoboSkills Dashboard V0.2 — Standalone Installation & Complete User Tutorial

> **Format:** Strictly **2 steps per screen**, with numbered badges, click highlights, and exact commands to type.  
> **Standalone Mode:** Runs directly on **Ubuntu 22.04**, **macOS**, or **Windows** — **NO VS Code required!**

---

## Screen 1 of 6 — Install & Launch the Standalone Dashboard (Steps 1–2)

![Dashboard Screen 1: Clone and Launch](images/dash_screen_01.png)

1. **[WRITE] Clone the Standalone Dashboard Repository:**
   ```bash
   git clone https://github.com/momar82/RoboSkills-Dashboard.git ~/RoboSkills-Dashboard
   ```
2. **[WRITE] Install Desktop App Icon & Launch:**
   ```bash
   cd ~/RoboSkills-Dashboard && bash install_desktop_app.sh && bash launch_dashboard.sh
   ```
   - *macOS:* Double-click **`launch_dashboard.command`** (creates `.venv` and opens `http://127.0.0.1:8765`).
   - *Windows:* Double-click **`launch_dashboard.bat`**.
   - *Zero-Internet Competition Laptop:* Run `bash installers/setup_student_laptop.sh --mode offline --workspace-action preserve` first.

---

## Screen 2 of 6 — 1st Select Your Robot Preset & Customize Kit 70211 / Custom Parts (Steps 3–4)

![Dashboard Screen 2: Select Robot and Customize Kit 70211](images/dash_screen_02.png)

3. **[CLICK] Select 1 of the 9 Modular AMR Robots (or Custom Robot):** Pick your robot card in **1. Choose Robot** (Beginner) or **Tab 0: Select Robot & Kit 70211** (Advanced). All kinematics (`2wd_diff`, `4wd_diff`, `4wd_mecanum`, `4wd_xdrive`, `3wd_omni`), dimensions, motors, wheels, gears, Titan CAN IDs, dual T-Mini LiDARs, 3D camera, and GPIO auto-populate.
4. **[CLICK / WRITE] Customize Any Kit 70211 Part or Enter Custom Parameters:** Change any dropdown across all 12 hardware categories (5 Maverick DC Motors `75001-192`..`995`, 5 Wheels, Gears/Belts/Chains, Titan, VMX2, Power/Batteries, Dual/Single T-Mini LiDAR, 3D Depth Camera, Parsec/Ultrasonic/IR/Cobra/Limit Sensors, Smart Servos & Cypher MAX Encoders) — or pick **`Custom`** to enter manual specifications — then click **💾 Save & Activate Robot Config**.

---

## Screen 3 of 6 — Connect Laptop to VMX2 Robot & Push ROS 2 Configs (Steps 5–6)

![Dashboard Screen 3: Connect SSH and Deploy Configs](images/dash_screen_03.png)

5. **[WRITE & CLICK] Connect to the Studica VMX2 Robot:** Open **Tab 1: Setup**, enter Robot IP **`172.22.11.2`** (Development Ethernet) or **`10.12.34.2`** (Competition Hotspot `vmx-1234`), username **`vmx`**, and click **Test & Connect SSH** (or click **Auto-Detect Robot** for mDNS/ARP discovery).
6. **[CLICK] Sync Clock & Deploy Configs:** Click **Sync Robot Clock (UTC)** and **Generate & Push ROS 2 Configs** (pushes validated `studica_params.yaml`, `ydlidar_params.yaml`, `slam_toolbox.yaml`, `nav2_params.yaml`, and `robot.urdf`). For a fresh robot, click **Robot Clean & Fresh Setup Wizard...** (zero robot internet required).

---

## Screen 4 of 6 — Wake Robot, Inspect Digital Twin & Drive Safely (Steps 7–8)

![Dashboard Screen 4: Wake All Systems and Safe Drive](images/dash_screen_04.png)

7. **[CLICK] Wake Up All Systems:** Click **⚡ Wake Up All Systems** to start Studica Core, Titan CAN driver, LiDAR, and 3D Camera (motors stay locked at `0.0`). Tap any hotspot on **3. My Robot** (LiDAR, Camera, Wheels, VMX2 Brain, GPIO LEDs) to inspect live telemetry.
8. **[DRIVE / E-STOP] Hold-to-Drive Safely:** Open **Drive**, keep **Turtle (0.18 m/s)** selected for first tests, and hold **W / A / S / D** (**Q / E** strafe on Mecanum/X-Drive) or a USB/Bluetooth Gamepad. Press **Space** or the persistent red **E-STOP** button at any time for instant software-interlocked stop.

---

## Screen 5 of 6 — Motor Bench Tester & Full VMX GPIO Auto-Test Suite (Steps 9–10)

![Dashboard Screen 5: Motor Bench Tests and GPIO Auto-Test](images/dash_screen_05.png)

9. **[CLICK] Verify Wheel Direction & Encoders (Tab 3):** Elevate the robot chassis off the ground, select Titan Port **M0–M3**, click **Test Forward (+)** / **Test Reverse (-)** (safely bounded ≤60% duty, ≤3.0s), adjust CW/CCW direction or encoder invert checkboxes, and click **Save, Apply to Robot & Restart Core**.
10. **[CLICK] Run Full VMX GPIO Auto-Test (Tab 5):** Open **Full GPIO Test Suite** and click **▶ Run Full Auto Test (All Outputs)** to verify real `HIGH (1)` / `LOW (0)` readback on every VMX HiCurrDIO/FlexDIO channel and test physical inputs live at 10 Hz.

---

## Screen 6 of 6 — 2D SLAM Mapping, Autonomous Nav2, 3D VSLAM & Diagnostics (Steps 11–12)

![Dashboard Screen 6: SLAM Nav2 VSLAM and Diagnostics](images/dash_screen_06.png)

11. **[CLICK] Draw & Save a 2D Map (Tab 7 / Map & Go):** Click **▶ Start 2D SLAM**, drive slowly around the arena, type a map name (e.g., `arena_map`), and click **💾 Save Map**.
12. **[CLICK] Autonomous Navigation, 3D VSLAM & Export:** Click anywhere on the map to place a Goal Pin and press **▶ Send Nav2 Autonomous Goal** — or switch to **Tab 8: VSLAM** to run laptop-offloaded 3D `rtabmap_slam` — or open **Tab 9: Diagnostics & ROS 2** to inspect live nodes/topics/services and export a JSON report.

---

## 🧩 Complete Summary of All Standalone Dashboard Functions

- **Beginner Student Cockpit (6 Guided Views + Password-Locked Coach Setup):** *1. Choose Robot*, *2. Build Robot (BOM & Kit 70211)*, *3. My Robot Digital Twin*, *4. Drive*, *5. Map & Go*, *6. Missions & Labs*, *Coach Setup*.
- **Advanced 11-Tab Pro Console:** *Tab 0: Select Robot & Kit 70211*, *Tab 0b: Build BOM & Kit*, *Tab 1: Setup & Fresh Robot Wizard*, *Tab 2: Robot Status & Pi Power*, *Tab 3: Motor & Mechanical*, *Tab 4: RC Controller & Keyboard Teleop*, *Tab 5: VMX GPIO & Full Auto-Test*, *Tab 6: 4-Pane Live Sensors & 3D Extrinsics*, *Tab 7: 2D SLAM & Nav2*, *Tab 8: Distributed 3D VSLAM*, *Tab 9: ROS 2 Graph & Audit Export*.
- **Bundled Python Mission SDK (`roboskills_api` / `rdms_api`):** Write standalone Python scripts against `StudicaRobot(host="172.22.11.2")` directly from any terminal or IDE.
