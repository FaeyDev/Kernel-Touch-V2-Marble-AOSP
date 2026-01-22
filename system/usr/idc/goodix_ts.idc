# Input device configuration file for a touch screen that supports pressure,
# size and orientation.  The pressure and size scale factors were obtained
# by measuring the characteristics of the device itself and deriving
# useful approximations based on the resolution of the touch sensor and the
# display.
#
# Note that these parameters are specific to a particular device model.
# Different parameters will need to be used for other devices.

# Basic Parameters
device.internal = 1
touch.deviceType = touchScreen
touch.orientationAware = 1
touch.gestureMode = spots

# Size
touch.size.calibration = diameter
touch.size.scale = 100.000
touch.size.bias = 0.000
touch.size.isSummed = 1

# Pressure
touch.pressure.calibration = physical
touch.pressure.scale = 0.0001

# Orientation
touch.orientation.calibration = interpolated
touch.distance.calibration = scaled
touch.distance.scale = 0.001
touch.coverage.calibration = box
