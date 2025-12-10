# 🎄 Lumière de Noël | 3D 手势交互圣诞树

<p align="center">
    <img src="https://img.shields.io/badge/Three.js-r160-black?logo=three.js" alt="Three.js">
    <img src="https://img.shields.io/badge/MediaPipe-Hands-blue?logo=google" alt="MediaPipe">
    <img src="https://img.shields.io/badge/GSAP-Animation-green?logo=greensock" alt="GSAP">
    <img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="License">
</p>

> **"左手代码，右手浪漫，用 0 和 1 编织赛博世界的专属惊喜。"** 🎅✨

## 📖 项目介绍

**Lumière de Noël** (法语：圣诞之光) 是一个基于 Web 前端技术的 3D 互动圣诞礼物。

区别于传统的静态网页，本项目利用 **Three.js** 打造了电影级的 PBR 材质与光影效果，并结合 **MediaPipe** 人工智能视觉识别技术，实现了**无接触式的手势交互**。

你可以通过握拳召唤圣诞树，张手引爆粒子星云，甚至通过捏合手势在虚空中抓取并查看承载回忆的照片。这是一个集技术展示与情感表达于一体的硬核浪漫项目。

## ✨ 核心功能

*   **🤖 AI 手势识别**：基于 MediaPipe Hands，无需穿戴设备，通过摄像头实时识别手部动作。
*   **🌟 粒子形态切换**：
    *   `Closed` 状态：粒子自然堆叠，汇聚成一颗挂满红金装饰球与礼物的圣诞树。
    *   `Open` 状态：粒子遵循物理散射算法炸裂，形成环绕漂浮的球形星云。
*   **🖼️ 沉浸式照片墙**：支持上传本地照片，照片会自动生成双面卡片并在 3D 空间中螺旋上升。
*   **🤏 交互式查看**：在星云状态下，使用“捏合”手势可抓取并放大查看任意一张照片。
*   **🎨 影棚级渲染**：使用 `MeshPhysicalMaterial` 物理材质、`RoomEnvironment` 环境贴图以及 HDR 光照流程，还原车漆般的金属质感。

## 🛠️ 技术栈

*   **核心引擎**：[Three.js](https://threejs.org/) (WebGL 3D 渲染)
*   **视觉算法**：[MediaPipe Hands](https://developers.google.com/mediapipe) (手部关键点追踪)
*   **动画引擎**：[GSAP](https://gsap.com/) (丝滑的补间动画)
*   **后期处理**：UnrealBloomPass (辉光特效), ACESFilmicToneMapping (电影级色调)

## 🚀 快速开始

本项目为纯前端项目，无需配置复杂的后端环境。

### 方法一：使用内置服务器（推荐，支持手机访问）

1.  克隆仓库到本地：
    ```bash
    git clone https://gitee.com/ding-juncai/3d-gesture-christmas-tree.git
    cd 3d-gesture-christmas-tree
    ```

2.  生成 PWA 图标：
    - 用浏览器打开 `generate-icons.html`
    - 下载并重命名为 `icon-192.png` 和 `icon-512.png`
    - 放在项目根目录

3.  启动服务器：
    ```bash
    node server.js
    # 或者
    npm start
    ```

4.  访问应用：
    - 💻 电脑：`http://localhost:8080`
    - 📱 手机：`http://[显示的IP地址]:8080`（确保同一 Wi-Fi）

### 方法二：使用 VS Code Live Server

1.  使用 VS Code 打开项目文件夹。
2.  安装 **Live Server** 插件。
3.  右键点击 `index.html`，选择 **"Open with Live Server"**。

### 📱 手机部署指南

详细的移动端部署步骤请查看 **[DEPLOY.md](./DEPLOY.md)**，包括：
- 局域网访问配置
- 在线部署（Vercel/Netlify/GitHub Pages）
- PWA 安装教程
- 故障排除

> **⚠️ 注意**：由于浏览器安全策略（CORS）和 ES Module 模块加载限制，**请勿直接双击 `index.html` 打开**，必须通过 HTTP 服务器运行。
