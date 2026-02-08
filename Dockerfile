# =====================================================
# 树莓派5 ROS1 Noetic SLAM Docker 镜像
# 包含: hector_slam, gmapping, rf2o, map_server
# =====================================================
FROM ros:noetic-ros-base-focal

# 设置环境，避免交互式安装卡住
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# ---- 1. 安装基础工具 ----
RUN apt-get update && apt-get install -y \
    vim \
    nano \
    git \
    wget \
    python3-pip \
    python3-catkin-tools \
    ros-noetic-tf2-ros \
    ros-noetic-tf \
    ros-noetic-rviz \
    && rm -rf /var/lib/apt/lists/*

# ---- 2. 安装 SLAM 相关包 ----
RUN apt-get update && apt-get install -y \
    ros-noetic-hector-slam \
    ros-noetic-gmapping \
    ros-noetic-map-server \
    ros-noetic-laser-scan-matcher \
    ros-noetic-teleop-twist-keyboard \
    && rm -rf /var/lib/apt/lists/*

# ---- 3. 创建 catkin 工作空间 ----
RUN mkdir -p /root/catkin_ws/src
WORKDIR /root/catkin_ws

# ---- 4. 编译你的雷达驱动（以 cspc_lidar 为例）----
# 如果你的雷达驱动有 ROS1 版本，在这里 clone
# 如果没有 ROS1 版本，后面会教你怎么处理
# RUN cd /root/catkin_ws/src && \
#     git clone https://github.com/你的雷达ROS1驱动.git

# ---- 5. 编译工作空间 ----
RUN /bin/bash -c "source /opt/ros/noetic/setup.bash && \
    cd /root/catkin_ws && \
    catkin_make"

# ---- 6. 设置环境变量 ----
RUN echo "source /opt/ros/noetic/setup.bash" >> /root/.bashrc && \
    echo "source /root/catkin_ws/devel/setup.bash" >> /root/.bashrc

# 工作目录
WORKDIR /root/catkin_ws

CMD ["/bin/bash"]
