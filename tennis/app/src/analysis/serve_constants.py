"""
A file to store all constants. Having constants to represent each section
and each part of those sections. These then have associated weightings,
optimal values and optimal ranges stored in dictionaries.
"""
# Flag constant to be used
FLAG = 0.5

# Constants for each section of the serve
SRV_RELEASE = "R"
SRV_LOADING = "L"
SRV_COCKING = "C"
SRV_CONTACT = "CO"

# Constants for each part for each section of the serve

SRV_REL_BALL_POS = "BP"
SRV_REL_BALL_ANGLE = "BA"

SRV_LOAD_SHOULDER_TILT = "ST"
SRV_LOAD_PELVIS_TILT = "PT"
SRV_LOAD_ROTATION = "ROT"
SRV_LOAD_LEG = "LEG"

# SRV_COC_RACKET_DIR = "RD"
SRV_COC_SHOULDER_EXTERNAL_ROTATION = "SER"
SRV_COC_SHOULDER_ABDUCTION = "SA"
SRV_COC_ELBOW_FLEXION = "EF"
SRV_COC_WRIST = "WR"

SRV_CON_TRUNK = "TR"
SRV_CON_ABDUCTION = "AB"
SRV_CON_WRIST = "CR"
SRV_CON_ELBOW_FLEXION = "CEF"

SRV_REL_CONSTANTS = [SRV_REL_BALL_POS, SRV_REL_BALL_ANGLE]
SRV_LOAD_CONSTANTS = [SRV_LOAD_SHOULDER_TILT, SRV_LOAD_PELVIS_TILT, SRV_LOAD_ROTATION, SRV_LOAD_LEG]
SRV_COC_CONSTANTS = [SRV_COC_SHOULDER_EXTERNAL_ROTATION, SRV_COC_SHOULDER_ABDUCTION, SRV_COC_ELBOW_FLEXION, SRV_COC_WRIST]
SRV_CON_CONSTANTS = [SRV_CON_TRUNK, SRV_CON_ABDUCTION, SRV_CON_WRIST, SRV_CON_ELBOW_FLEXION]
SRV_CONSTANTS = {
    SRV_RELEASE: SRV_REL_CONSTANTS,
    SRV_LOADING: SRV_LOAD_CONSTANTS,
    SRV_COCKING: SRV_COC_CONSTANTS,
    SRV_CONTACT: SRV_CON_CONSTANTS,
}


# Constant for each weighting for each section of the serve
SRV_WEIGHT = {SRV_RELEASE: 1.0, SRV_LOADING: 1.0, SRV_COCKING: 1.0, SRV_CONTACT: 1.0}

# Constant for each weighting for each part of the sections of the serve
# Can redo with a dominance matrix
SRV_PART_WEIGHT = {
    SRV_REL_BALL_POS: 0.05494055,
    SRV_REL_BALL_ANGLE: 0.065934066,
    SRV_LOAD_SHOULDER_TILT: 0.043956044,
    SRV_LOAD_PELVIS_TILT: 0.021978022,
    SRV_LOAD_ROTATION: 0.010989011,
    SRV_LOAD_LEG: 0.010989011,
    SRV_COC_SHOULDER_EXTERNAL_ROTATION: 0.098901099,
    SRV_COC_SHOULDER_ABDUCTION: 0.142857143,
    SRV_COC_ELBOW_FLEXION: 0.120879121,
    SRV_COC_WRIST: 0.10989011,
    SRV_CON_TRUNK: 0.021978022,
    SRV_CON_ABDUCTION: 0.10989011,
    SRV_CON_WRIST: 0.087912088,
    SRV_CON_ELBOW_FLEXION: 0.98901099
}

# Constant for each desired value and its range
SRV_PART_OPTIMAL_VALUE = {
    SRV_REL_BALL_POS: 0,                        # referring to difference between xPos of ball and baseline
    SRV_REL_BALL_ANGLE: 100,                    # Shoulder abduction for release
    SRV_LOAD_SHOULDER_TILT: 8,                 # Has to be greater than this value
    SRV_LOAD_PELVIS_TILT: 8,                   # Has to be greater than this value
    SRV_LOAD_ROTATION: 5,                     # Temporary value, needs to be better quantified
    SRV_LOAD_LEG: 14.7,                         # Might need to be adjusted for beginners, greater than this value
    SRV_COC_SHOULDER_EXTERNAL_ROTATION: 94,     # changed point of reference, greater than this for beginners
    SRV_COC_SHOULDER_ABDUCTION: 101,
    SRV_COC_ELBOW_FLEXION: 104,
    SRV_COC_WRIST: 66,
    SRV_CON_TRUNK: 48,
    SRV_CON_ABDUCTION: 100,
    SRV_CON_WRIST: 15,
    SRV_CON_ELBOW_FLEXION: 170                   # adjusted for point of reference
}

# Constants for acceptable range +- from optimal value
SRV_PART_OPTIMAL_RANGE = {
    SRV_REL_BALL_POS: 0.5,
    SRV_REL_BALL_ANGLE: 10,
    SRV_LOAD_SHOULDER_TILT: 5,
    SRV_LOAD_PELVIS_TILT: 5,
    SRV_LOAD_ROTATION: 4,
    SRV_LOAD_LEG: 11.7,
    SRV_COC_SHOULDER_EXTERNAL_ROTATION: 12,
    SRV_COC_SHOULDER_ABDUCTION: 13,
    SRV_COC_ELBOW_FLEXION: 12,
    SRV_COC_WRIST: 19,
    SRV_CON_TRUNK: 7,
    SRV_CON_ABDUCTION: 10,
    SRV_CON_WRIST: 8,
    SRV_CON_ELBOW_FLEXION: 10
}

# Constant for each maximum reasonable value
SRV_PART_MAX_REASONABLE_VALUE = {
    SRV_REL_BALL_POS: 4,
    SRV_REL_BALL_ANGLE: 180,
    SRV_LOAD_SHOULDER_TILT: 45,
    SRV_LOAD_PELVIS_TILT: 45,
    SRV_LOAD_ROTATION: 90,
    SRV_LOAD_LEG: 360,
    SRV_COC_SHOULDER_EXTERNAL_ROTATION: 180,
    SRV_COC_SHOULDER_ABDUCTION: 180,
    SRV_COC_ELBOW_FLEXION: 180,
    SRV_COC_WRIST: 90,
    SRV_CON_TRUNK: 90,
    SRV_CON_ABDUCTION: 180,
    SRV_CON_WRIST: 90,
    SRV_CON_ELBOW_FLEXION: 200
}

# Constant for each minimum reasonable value
SRV_PART_MIN_REASONABLE_VALUE = {
    SRV_REL_BALL_POS: -2,
    SRV_REL_BALL_ANGLE: 0,
    SRV_LOAD_SHOULDER_TILT: -45,
    SRV_LOAD_PELVIS_TILT: -45,
    SRV_LOAD_ROTATION: 0,
    SRV_LOAD_LEG: -360,
    SRV_COC_SHOULDER_EXTERNAL_ROTATION: 0,
    SRV_COC_SHOULDER_ABDUCTION: 0,
    SRV_COC_ELBOW_FLEXION: 0,
    SRV_COC_WRIST: 0,
    SRV_CON_TRUNK: 0,
    SRV_CON_ABDUCTION: 0,
    SRV_CON_WRIST: 0,
    SRV_CON_ELBOW_FLEXION: 0
}

# Constants to distinguish the type of improvement the user has made
BIG_IMPROVEMENT = 1
SMALL_IMPROVEMENT = 0.5
SMALL_OVER_ADJUSTMENT = -1
BIG_OVER_ADJUSTMENT = -0.5
NO_IMPROVEMENT = 0

# Scaling value to account for different scales of the video
SCALING_CONSTANT = 299/1920



