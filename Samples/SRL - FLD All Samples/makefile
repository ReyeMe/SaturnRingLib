# Configuration
SRL_MAX_TEXTURES = 1            # Number of VDP1 texture slots
SRL_MODE = NTSC                 # Valid options are PAL or NTSC
SRL_HIGH_RES = 0                # 480i mode
SRL_FRAMERATE = 1               # Framerate control (0=dynamic, 1=< 60/value)
SRL_MAX_CD_BACKGROUND_JOBS = 1  # Maximum number of files GFS can open at once
SRL_MAX_CD_FILES = 128          # Maximum number of files on a CD (the root holds one directory per sample)
SRL_MAX_CD_RETRIES = 5          # Number of times to retry on unsuccessful read

# File loader: links the FLD kernel into the program (SRL::Fld::ExecGame)
SRL_USE_FLD = 1

# Sound driver specific configuration
SRL_USE_SGL_SOUND_DRIVER = 0    # Set to 1 if you want to use SGL sound driver, this will copy necessary files into the CD folder
SRL_ENABLE_FREQ_ANALYSIS = 0    # Set to 1 if you want to enable frequency analysis for CD audio, this will load a DSP program into effect slot 1, SGL sound driver must be enabled

# SGL configuration
SGL_MAX_VERTICES = 100          # Number of vertices that can be used
SGL_MAX_POLYGONS = 100          # Number of polygons that can be used
SGL_MAX_EVENTS = 1              # Number of events that can be used
SGL_MAX_WORKS = 1               # Number of works that can be used

# Disk name
CD_NAME = FLD_All_Samples

# Directory build will be placed into
BUILD_DROP = ./BuildDrop

# SRL installation directory
SRL_INSTALL_ROOT ?= ../..

# Find all .c and .cxx files
SOURCES = $(patsubst ./%,%,$(shell find src/ -name '*.c'))
SOURCES += $(patsubst ./%,%,$(shell find src/ -name '*.cxx'))

# Include shared makefile
SDK_ROOT = $(SRL_INSTALL_ROOT)/saturnringlib
include $(SDK_ROOT)/shared.mk

# pre/post build steps must not run alongside the main build (MAKEFLAGS=-j breaks them)
.NOTPARALLEL:
