# Configuring you camera and IMU
Перед запуском алгоритма необходимо создать конфигурационные файлы под используемую камеру и IMU-датчик.

Показывается на примере камеры GoPro10 со встроенным IMU.

## Список используемых инструментов.

converter [gopro_mp4_to_rosbag](https://github.com/AutonomousFieldRoboticsLab/gopro_ros) - инструмент для создания из снятого видео rosbag-файлов,  необходимых для проведения калибровки и проверки работы алгоритма.

kalibr_imu [allan_variance_ros](https://github.com/ori-drs/allan_variance_ros) дает сделать `imu.yaml` - файл с результатами калибровки шумов IMU-датчика.

kalibr_cam [Kalibr for gs/rs_imu_cam](https://github.com/ethz-asl/kalibr) для gs-камеры (Global Shutter).

kalibr_cam [Kalibr_for_rs_imu_cam](https://github.com/JzHuai0108/kalibr) форк для rs-камеры с imu дает сделать `gopro10_cam0.yaml` - файл с данными калибровки камеры.
 
[О разницах камер GS и RS](https://cctvlens.ru/publications/global-shutter-vs-rolling-shutter-podrobnyj-razbor/).


