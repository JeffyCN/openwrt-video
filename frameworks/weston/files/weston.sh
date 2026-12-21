# The env variables below can be overridden

# HACK to disable weston-keyboard process
# export WESTON_NO_KEYBOARD=1

# HACK to disable background
# export WESTON_NO_BACKGROUND=1

# HACK for old chromium, see:
# https://bugs.chromium.org/p/chromium/issues/detail?id=1279574
# export WL_OUTPUT_VERSION=3

# Increasing this can help to reduce tearing when dumping low-level DRM buffers
export WESTON_DRM_MIN_BUFFERS=2

# Allow using drm modifier, e.g. ARM AFBC
# export WESTON_ALLOW_GBM_MODIFIERS=1

# Enable extra bindings
# export WESTON_MOD_BINDING=1
# export WESTON_KEY_BINDING=1
# export WESTON_DEBUG_BINDING=1

# Enable black background for fullscreen views
# export WESTON_FULLSCREEN_BLACK_BACKGROUND=1

# Allow disabling unused CRTCs
# WESTON_DRM_MASTER=1

# Primary screen
# export WESTON_DRM_PRIMARY=eDP-1

# Single screen
# export WESTON_DRM_SINGLE_HEAD=1

# Fallback to any available connector
# export WESTON_DRM_HEAD_FALLBACK=1

# Connector selecting mode:
# default|primary|internal|external|external-dual
# export WESTON_DRM_HEAD_MODE=external-dual

# Screens layout direction
# horizontal|vertical|same-as
# export WESTON_OUTPUT_FLOW=vertical

# Virtual display size
# export WESTON_DRM_VIRTUAL_SIZE=1024x768

# Mirror mode
# none|fit|stretch
export WESTON_OUTPUT_MIRROR=fit

# Disable DRM plane hardware scale feature
# export WESTON_DRM_DISABLE_PLANE_SCALE=1

# Tag file for freezing weston display
export WESTON_FREEZE_DISPLAY=/tmp/.freeze_weston

# Wrap pointer around the outputs
# export WESTON_WRAP_POINTER=1

# Try to pin views to the assigned output
# export WESTON_OUTPUT_PIN=1

# Default window position
# <x>,<y>|center|center-left|center-right|center-top|center-bottom|left-top|left-bottom|right-top|right-bottom
# export WESTON_DEFAULT_POSITION=center

# Ignore touch-calibrator verification errors (e.g. small screen emulation)
# export WESTON_TOUCH_CALIBRATOR_IGNORE_VERIFY=1

# Set dynamic config file path
# export WESTON_DRM_CONFIG=/tmp/.weston_drm.conf
