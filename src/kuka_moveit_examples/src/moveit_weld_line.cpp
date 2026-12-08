#include <memory>

#include "moveit_example/moveit_example.hpp"

int main(int argc, char **argv)
{
    // Initialize ROS and create the Node
    rclcpp::init(argc, argv);
    auto const example_node = std::make_shared<MoveitExample>();
    rclcpp::executors::SingleThreadedExecutor executor;
    executor.add_node(example_node);
    std::thread([&executor]()
                { executor.spin(); })
        .detach();

    example_node->initialize();
    example_node->addBreakPoint();

    // Add robot platform
    example_node->addRobotPlatform();

    // Pilz PTP planner
    auto standing_pose = Eigen::Isometry3d(Eigen::Translation3d(0.3, 0, 1.8) *
                                           Eigen::Quaterniond::Identity());

    auto planned_trajectory = example_node->planToPoint(
        standing_pose, "pilz_industrial_motion_planner", "PTP");
    if (planned_trajectory != nullptr)
    {
        example_node->drawTrajectory(*planned_trajectory);
        example_node->addBreakPoint();
        example_node->moveGroupInterface()->execute(*planned_trajectory);
    }
    example_node->addBreakPoint();

    // Shutdown ROS
    rclcpp::shutdown();
    return 0;
}
