```
git submodule add https://github.com/EloiStree/2026_02_22_gdp_3d_xr_macro_partition.git addons/2026_02_22_gdp_3d_xr_macro_partition
git submodule update --init --recursive
```

```
git clone https://github.com/EloiStree/2026_02_22_gdp_3d_xr_macro_partition.git addons/2026_02_22_gdp_3d_xr_macro_partition
```

---------------------------

# 2026_02_22_gdp_3d_xr_macro_partition

> Allows macros to be created by moving `Node3D` objects instead of writing them manually.

In the context of the **NES Controller workshop**:  
https://github.com/EloiStree/2026_01_18_gdp_nes_controller_udp  

And to support fun XR Toolkit learning:
- [https://docs.godotengine.org/en/latest/tutorials/xr/introducing_xr_tools.html](https://docs.godotengine.org/en/latest/tutorials/xr/introducing_xr_tools.html)
- https://github.com/EloiStree/2026_05_11_WorkshopHelloGodotXR/

The goal is to provide an easy-to-use learning tool that enables **real-time adjustment of macro timing in XR**.

## First Version

### Partition Pattern

* One point defines the **start** of the timer, and a second point defines the **end**.
* Place 3D elements between them to adjust timing visually.

### Raycast Pattern

* Place arrows that raycast in two directions to determine where the action comes from and where it goes.
* The distance between objects represents the timing.

## Generated Text Format Example

```
A+ 80> A- 100> MC= 2000> AL_20
A_60 800> B_60 800> Y_60 800> X_60 800>
A|1000 B|2000 Y|3000 X|4000
```

## Syntax Rules

* `+` : Press
* `-` : Release
* `=` : Press and release with a 60 ms frame between
* `N_60` : Expanded to `N+ 60> N-`
* `A|1000` : Ignore relative timing. Trigger **A** at 1000 ms.
* `A_200|1000` : Ignore relative timing. Press **A** at 1000 ms and hold for 200 ms.

