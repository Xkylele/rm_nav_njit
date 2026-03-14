cmds=(
    "ros2 launch r2n_bringup_pkg nav.launch.py"
	"ros2 launch autopatrol_robot start_patrol.launch.py"
	"ros2 launch serial_node serial_comm.launch.py "
	 )

# "ros2 run tf2_ros static_transform_publisher 0 0 0 -45 0 0 map odom"
for cmd in "${cmds[@]}"
do
	echo Current CMD : "$cmd"
	gnome-terminal -- bash -c "cd $(pwd);source install/setup.bash;$cmd;exec bash;"
	sleep 2.0
done
