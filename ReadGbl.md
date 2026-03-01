# === Nav2 Bringup (localization only, no SLAM) ===
修改：
wrong：我看错了 一个是 bring_up launch 一个是navigation launch
bringup的launch参数：
slam：默认false
是否启动localization： not 'slam'  localization启动包含amcl节点
所以想办法不启动acml

navigation的launch：
没有map slam localization参数 只是启动单纯的navigation 所以 是不启动acml的而且需要有人发布/map 才可以

# === 整体框架 === #
TF:
map->camera_init->body->body_2d

(map->odom)
map->camera_init: 由map_trans_pkg下的relocalization节点发布 本质是ICP 通过对齐扫描的点云和先验点云对应 确定机器人在地图的某个位置 相比基础的导航amcl的优势： 不需要人为给定2Destimate才能进行定位

(odom->base_link) 
camera_init->body:由fastlio2的mapping的launch启动

（base_link->livox_frame）
body->body_2d: 由map_trans_pkg下的pointcloud2_to_laserscan节点发布

Topic & Node:
livox_ros_driver2的msg_MID360 launch 发布 /livox/imu /livox/lidar

fastlio2的mapping launch 订阅/livox/imu /livox/lidar 
发布/cloud_registered 以及 /cloud_registered_body

relocalization_node 订阅 /cloud_registered 使用ICP点云对齐来 定位 发布map->camera_init
pointcloud2_to_laserscan 订阅/cloud_registered_body 发布 /scan 即将点云转为二维数据

/scan 由local_costmap/local_costmap 订阅 发布局部代价地图

map_for_nav2 读取静态pgm 发布/map 作为静态地图

剩下的具体由navigation的launch实现






2.27汇报
加入了serial_node 订阅/cmd_vel 发送串口
param_nav2_test 采用四轮舵轮控制模型 加入更改velocity_smoother的配置 现在cmd_vel有vy

有时候TF会有问题 导致导航失败
实际调车优化参数
雷倒倒置参数？？