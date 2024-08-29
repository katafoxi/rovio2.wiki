[BASE: ROS install](https://wiki.ros.org/Documentation) and [catkin install](https://catkin-tools.readthedocs.io/en/latest/quick_start.html)



Для разработки и тестов понадобится Ubuntu 20.04 либо Docker.
Устанавливаем toolbox одной командой по примеру [установки ROS](https://wiki.ros.org/ROS/Installation/TwoLineInstall/)

```bash
wget -c https://github.com/katafoxi/rovio2/blob/bigrefactor/scripts/install_toolbox.sh && chmod +x ./install_toolbox.sh && ./install_toolbox.sh
```
В предоставляемом репозитории существует несколько конфигурациооных наборов:1-Install-ROS-and-catkin.md

`cfg/euroc` - kit для 2xEUROC_cam + IMU. Тестовый набор из оригинального репозитория.

`cfg/gopro10` - kit для камеры GoPro 10. Подходит только для оффлайн-работы ROVIO по записанным видео, потому что камера пока не умеет транслировать IMU-поток данных при работе в режиме USB-камеры.

`cfg/gopro10_bno055` - kit для связки GoPro 10 + IMU_bno055. Подходит для онлайн работы ROVIO.

Для создания новой конфигурации предлагается использовать одну из представлленных в качестве опоры.

После установки и сборки предлагается экспортировать несколько переменных
окружения для удобства дальнейшей работы.

Чтобы сделать переменную доступной после перезагрузки операционной системы, необходимо добавить ее объявление в соответствующий файл конфигурации вашей оболочки  .bashrc для Bash.
Для этого в `install_toolbox.sh` присутствует следующее:
```bash
# Describe path to WorkSpace for toolbox
WS=$HOME/ws1
WSR=${WS}/src/rovio # path to ROVIO

# cfg_kit - наименование набора конфигов и лаунчеров для 
# определенной комбинации камера + IMU-датчик.
kit_name="gopro10_bno055"
kit_dir=${WSR}/cfg/${kit_name}
kit_clbr="${kit_dir}/calibration"
echo -e "
# ROVIO Toolbox environment
#-----------------------------------------
export WS=${WS} \n\
export WSR=${WSR} \n\
export kit_name=${kit_name} \n\
export kit_dir=${kit_dir} \n\
export kit_clbr=${kit_clbr} \n\
source ${WS}/devel/setup.bash \n
#-----------------------------------------" >> ~/.bashrc
source "$HOME"/.bashrc
```
Для создания новой своей конфигурации в `install_toolbox.sh` необходимо заменить значение переменной `kit_name="gopro10_bno055"`.