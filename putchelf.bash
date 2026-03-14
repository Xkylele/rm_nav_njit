# 每次删除完install 目录后 要重新patchelf一下
# 如果fastlio的mapping出现error symbol lookup error: /lib/x86_64-linux-gnu/libpcl_io.so.1.12: undefined symbol: libusb_set_option
# 需要打补丁
# 打完用print-rpath检查
# patchelf --print-rpath /home/lele/Desktop/rm_nav_njit/install/fast_lio/lib/fast_lio/fastlio_mapping
cmds=(
        "patchelf \
        --set-rpath "/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu:/opt/ros/humble/lib" \
        --force-rpath \
        /home/lele/Desktop/rm_nav_njit/install/fast_lio/lib/fast_lio/fastlio_mapping"
	 )


for cmd in "${cmds[@]}"
do
	echo Current CMD : "$cmd"
	gnome-terminal -- bash -c "cd $(pwd);source install/setup.bash;$cmd;exec bash;"
	sleep 0.5
done

# patchelf \
#   --set-rpath "/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu:/opt/ros/humble/lib" \
#   --force-rpath \
#   /home/lele/nav_ros2_ws/install/fast_lio/lib/fast_lio/fastlio_mapping