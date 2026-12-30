# Torizon OS keeps the GPU userspace out of the base image, and meta-oe
# links fastfetch directly against what PACKAGECONFIG enables.
PACKAGECONFIG:remove = "egl opencl"
