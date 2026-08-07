# ceres-solver is pulled in as a math dependency of the ROS 2 stack
# (moveit / nav2). Gate the empty-package allowance on the ros2-jazzy
# DISTRO_FEATURE so it only applies to robotics builds.
ALLOW_EMPTY:${PN} = "${@bb.utils.contains('DISTRO_FEATURES', 'ros2-jazzy', '1', '0', d)}"