# Flash LiDAR optics and time of flight

Lezly Murphy · Columbia University · ELEN 4488 · Fall 2022

[Read the two-page paper] (paper/flash_lidar.pdf) · [Numerical results](radii.csv)

Research Question: How large must a centered circular detector be to collect 80% of a geometric spot? In this archived Zemax analysis the required diameter grows from about 21 µm on axis to 214 µm at 20°.

![Geometric energy versus radius at three field angles](paper/energy.png)

| Field | 50% radius (µm) | 80% radius (µm) | 90% radius (µm) |
|---:|---:|---:|---:|
| 0° | 8.2 | 10.7 | 14.4 |
| 14° | 56.5 | 81.0 | 95.4 |
| 20° | 71.8 | 107.2 | 131.2 |


## Reproduce the analysis

Run from this directory with Python 3 and Pillow.

~~~sh
python -m pip install Pillow
python digitize.py
~~~


~~~matlab
[r,mu,s] = FlashLidarMetrics('lidar_data.txt',0);
plot(r)
xlabel('Sample')
ylabel('Range (m)')
~~~

The second argument is a calibrated delay in seconds. The function divides corrected path length by two for a co-located transmitter and receiver. One-way times require a different convention. No measured timing file is included.

## Optical model

![Archived Zemax prescription and ray layout](paper/layout.png)

Open a working copy of model/LidarModel.zos in OpticStudio with the companion ZDA alongside it. Check field angles and wavelength before exporting geometric encircled energy relative to the centroid. See the paper for the validation procedure.


