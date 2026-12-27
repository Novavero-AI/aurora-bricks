# aurora-bricks

A small brick breaker in front of northern lights, written in C++ with
[SDL3](https://www.libsdl.org) and CMake. It is a complete project to try a
Windows build on.

It plays by itself until you press Left or Right, or move the mouse. Esc closes
the window.

## Run it

With CMake, a C++20 compiler and SDL3 installed, on macOS or Linux:

```console
$ cmake -B build -DCMAKE_BUILD_TYPE=Release
$ cmake --build build
$ ./build/aurora-bricks
```

## Build it with nova-nix

On Windows, with [nova-nix](https://github.com/Novavero-AI/nova-nix) 0.24 or
later and no compiler installed:

```powershell
nova-nix init
nova-nix build .
.\result\bin\aurora-bricks.exe
```

`nova-nix init` writes the recipe, `default.nix`.
[Build a CMake project on Windows](https://novavero.ai/docs/nova-pkgs/guides/cmake-on-windows)
says what is in it. `nova-nix bundle .` makes a folder that runs on a PC without
nova-nix.
