# Build Configuration
There are different build variables that can be set when compiling rovio:

* ROVIO_NMAXFEATURE: Maximal number of features for rovio
* ROVIO_NCAM: Number of enabled cameras
* ROVIO_NLEVELS: Number of image levels for the features
* ROVIO_PATCHSIZE: Size of patch (edge length in pixel, lowest pyramid level)
* ROVIO_NPOSE: Calibration mode for handling additional external pose measurements. 0: no additional calibration, 1: the transformation between the rovio inertial frame (W) and the reference inertial frame (I) is co-estimated, 2: the transformation between the inertial frames (like 1) and between the two body frames (IMU M and reference body V) are co-estimated.

For instance you can configure rovio to use two cameras by using -DROVIO_NCAM=2. If you change these configurations you have to rebuild rovio (if using catkin build you might have to enforce a rebuild).

### build ROVIO without opengl scene 
```
catkin build rovio --cmake-args -DCMAKE_BUILD_TYPE=Release
```

### build ROVIO with opengl scene 
* install dependencies: opengl, glut, glew:
```
sudo apt-get install freeglut3-dev libglew-dev
```
* after trying build rovio
```
catkin build rovio --cmake-args -DCMAKE_BUILD_TYPE=Release -DMAKE_SCENE=ON
```

[Сборка](https://github.com/patrickpoirier51/ROVIO) кода согласно инструкции на github, с использованием инструментов catkin, необходимо уменьшить количество одновременных заданий и использование памяти, чтобы процесс сборки не зависал после исчерпания всех ресурсов. 
`-DROVIO_NCAM=1` - параметр для использования только одной камеры
```
catkin build rovio -j 1 --mem-limit 50% --cmake-args -DCMAKE_BUILD_TYPE=Release -DMAKE_SCENE=ON -DROVIO_NCAM=1
```
