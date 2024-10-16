import cv2
import mediapipe as mp
import numpy as np
from analysis.serve_constants import SCALING_CONSTANT

def get_shoulder_rotation(results):
    '''
    This function will return the shoulder rotation angle
    :param results: Mediapipe pose results
    :return: shoulder rotation angle
    '''
    landmarks = results.pose_landmarks.landmark
    # Right arm
    right_elbow = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].z])
    right_wrist = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].z])
    right_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].x,
                               landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].y,
                               landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].z])
    right_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].z])


    upper_arm = right_elbow - right_shoulder
    forearm = right_wrist - right_elbow
    torso = right_shoulder - right_hip

    upper_norm = upper_arm / np.linalg.norm(upper_arm)

    torso_xy = np.array([torso[0], torso[1], 0])
    torso_xy = torso_xy / np.linalg.norm(torso_xy)

    # get the vector perpendicular to torso_xy one the plane z=0
    R = [0, 0, 1]
    # Project the forearm onto the plane perpendicular to the upper arm
    forearm_proj = forearm - np.dot(forearm, upper_norm) * upper_norm
    forearm_proj = forearm_proj / np.linalg.norm(forearm_proj)

    # Calculate the angle between the projected forearm and the projected R
    dot_product = np.dot(R, forearm_proj)
    angle = np.arccos(np.clip(dot_product, -1.0, 1.0))

    # Determine the sign of the angle
    cross_product = np.cross(R, forearm_proj)
    if np.dot(cross_product, upper_norm) > 0:
        angle = -angle
    return np.degrees(angle)

def get_shoulder_abduction(results):
    '''
    Gets the shoulder abduction angle by comparing collar bone and elbow
    :param results: mediapipe pose results
    :return: shoulder abduction angle in degrees. Negative if arm is above shoulder
    '''

    landmarks = results.pose_landmarks.landmark

    #Shoulders
    right_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].x,
                                 landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].y,
                                 landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].z])
    #Elbow
    right_elbow = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].z])

    right_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].z])


    torso = right_shoulder - right_hip
    upper_arm = right_elbow - right_shoulder

    dot_product = np.dot(torso, upper_arm)
    magnitude_product = np.linalg.norm(torso) * np.linalg.norm(upper_arm)

    abduction = np.arccos(dot_product / magnitude_product)

    return abduction * 180 / np.pi

def get_left_shoulder_abduction(results):

    '''
    Gets the left shoulder abduction angle by comparing collar bone and elbow
    :param results: mediapipe pose results
    :return: shoulder abduction angle in degrees. Negative if arm is above shoulder
    '''

    landmarks = results.pose_landmarks.landmark

    #Shoulders
    right_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].x,
                               landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].y,
                               landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].z])
    left_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].x,
                              landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].y,
                              landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].z])

    #Elbow
    left_elbow = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_ELBOW.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_ELBOW.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_ELBOW.value].z])
    #get vector across the shoulders
    collar_vector = right_shoulder - left_shoulder

    #get vector from right shoulder to right elbow
    shoulder_elbow_vector = left_elbow - left_shoulder

    #project the shoulder-elbow vector onto the collar bone vector
    projected_vector = np.dot(shoulder_elbow_vector, collar_vector) * collar_vector

    #get the angle between the projected vector and the shoulder-elbow vector
    abduction = np.arccos(np.dot(projected_vector, shoulder_elbow_vector) / (np.linalg.norm(projected_vector)
                                                                             * np.linalg.norm(shoulder_elbow_vector)))

    return abduction * 180 / np.pi


def get_shoulder_tilt(results):
    '''
    This function will return the shoulder tilt angle (By comparing the shoulder and hip)
    :param results: Mediapipe pose results
    :return: shoulder tilt angle
    '''
    landmarks = results.pose_landmarks.landmark

    left_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].x,
                                landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].y,
                                landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].z])
    right_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].x,
                                 landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].y,
                                 landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].z])


    collar_vector = right_shoulder - left_shoulder

    #get the angle between the collar bone and the horizontal axis
    collar_length = np.linalg.norm(collar_vector)
    height = collar_vector[1]

    tilt = np.arcsin(height/collar_length)
    print(np.degrees(tilt))
    return np.degrees(tilt)

def get_hip_shoulder_separation(results):
    '''
    This function will return the hip shoulder separation angle on the xz plane
    :param results: Mediapipe pose results
    :return: angle of separation between hip and shoulder
    '''

    landmarks = results.pose_landmarks.landmark

    # Shoulders
    right_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].x,
                               landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].y,
                               landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].z])
    left_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].x,
                                landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].y,
                                landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].z])

    # Hips
    right_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].x,
                          landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].y,
                          landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].z])
    left_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].z])

    # flatten vectors to the xz plane
    right_shoulder[1] = 0
    left_shoulder[1] = 0
    right_hip[1] = 0
    left_hip[1] = 0

    # Calculate the angles
    hip_vector = right_hip - left_hip
    shoulder_vector = right_shoulder - left_shoulder

    hip_shoulder_dot = np.dot(hip_vector, shoulder_vector)
    hip_shoulder_norm = np.linalg.norm(hip_vector) * np.linalg.norm(shoulder_vector)
    hip_shoulder_sep = np.arccos(hip_shoulder_dot / hip_shoulder_norm)

    return hip_shoulder_sep * 180 / np.pi

def get_elbow_flexion(results):
    '''
    This function will return the elbow flexion angle
    :param results: Mediapipe pose results
    :return: elbow flexion angle
    '''
    landmarks = results.pose_landmarks.landmark
    # Right arm
    right_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].x,
                               landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].y,
                               landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].z])
    right_elbow = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].z])
    right_wrist = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].z])

    # Calculate the "true" angle using vector
    upper_arm = right_elbow-right_shoulder
    forearm = right_wrist - right_elbow

    dot_product = np.dot(forearm, upper_arm)
    magnitude_product = np.linalg.norm(forearm) * np.linalg.norm(upper_arm)

    flexion_angle = np.arccos(dot_product / magnitude_product)
    flexion_angle = flexion_angle * 180 / np.pi + 90

    return flexion_angle

def get_pelvic_tilt(results):
    '''
    Returns the pelvic tilt in degrees
    :param results: MediaPose pose results
    :return: pelvic tilt in degrees
    '''
    landmarks = results.pose_landmarks.landmark

    left_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].z])
    right_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].z])

    pelvis_vector = right_hip - left_hip

    ground_normal = np.array([0, 1, 0])

    cosine_angle = np.dot(pelvis_vector, ground_normal) / (np.linalg.norm(pelvis_vector) * np.linalg.norm(ground_normal))

    return 90 - np.arccos(cosine_angle) * 180 / np.pi

def get_wrist_angle(results):
    '''
    Returns the wrist angle in degrees
    :param results: MediaPose pose results
    :return: wrist angle in degrees
    '''
    landmarks = results.pose_landmarks.landmark

    right_wrist = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_WRIST.value].z])
    right_elbow = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ELBOW.value].z])
    right_index = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_INDEX.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_INDEX.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_INDEX.value].z])

    forearm = right_wrist - right_elbow
    hand = right_index - right_wrist

    cosine_angle = np.dot(forearm, hand) / (np.linalg.norm(forearm) * np.linalg.norm(hand))

    return 90 - np.arccos(cosine_angle) * 180 / np.pi

def get_knee_flexion(results):
    '''
    Returns the knee flexion angle in degrees
    :param results: MediaPose pose results
    :return: knee flexion angle in degrees
    '''
    landmarks = results.pose_landmarks.landmark

    right_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].z])
    right_knee = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_KNEE.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_KNEE.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_KNEE.value].z])
    right_ankle = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ANKLE.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ANKLE.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ANKLE.value].z])

    thigh = right_hip - right_knee
    calf = right_ankle - right_knee

    cosine_angle = np.dot(thigh, calf) / (np.linalg.norm(thigh) * np.linalg.norm(calf))
    return np.arccos(cosine_angle) * 180 / np.pi - 90

def get_ankle_dorsiflexion(results):
    '''
    Returns the ankle dorsiflexion angle in degrees
    :param results: MediaPose pose results
    :return: ankle dorsiflexion angle in degrees
    '''
    landmarks = results.pose_landmarks.landmark

    right_ankle = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ANKLE.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ANKLE.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_ANKLE.value].z])
    right_foot_index = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_FOOT_INDEX.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_FOOT_INDEX.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_FOOT_INDEX.value].z])
    right_heel = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HEEL.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HEEL.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HEEL.value].z])

    foot = right_foot_index - right_ankle
    heel = right_heel - right_ankle

    cosine_angle = np.dot(foot, heel) / (np.linalg.norm(foot) * np.linalg.norm(heel))

    return np.arccos(cosine_angle) * 180 / np.pi

def get_trunk_tilt(results):
    """
    Returns the trunk tilt angle in degrees, relative to the horizontal axis
    :param results: mediapipe pose results
    :return: trunk tilt angle in degrees
    """
    landmarks = results.pose_landmarks.landmark

    right_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].x,
                                 landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].y,
                                 landmarks[mp.solutions.pose.PoseLandmark.RIGHT_SHOULDER.value].z])
    right_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.RIGHT_HIP.value].z])
    left_shoulder = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].x,
                                landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].y,
                                landmarks[mp.solutions.pose.PoseLandmark.LEFT_SHOULDER.value].z])
    left_hip = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_HIP.value].z])

    # get the midline of the body
    middle_shoulder = (right_shoulder + left_shoulder)
    middle_hip = (right_hip + left_hip)

    # get the vector between the midpoints
    trunk_vector = middle_hip - middle_shoulder

    # get the angle between the trunk vector and the horizontal axis
    cos_angle = np.dot(trunk_vector, [1, 0, 0]) / np.linalg.norm(trunk_vector)


    return np.degrees(np.arccos(cos_angle)) - 90

def get_relative_ball_position(frame, results, scale=299):
    '''
    returns horizontal position of the ball relative to the players front foot
    param frame: frame to analyse
    :param results: mediapipe pose results
    '''

    landmarks = results.pose_landmarks.landmark

    left_foot = np.array([landmarks[mp.solutions.pose.PoseLandmark.LEFT_ANKLE.value].x,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_ANKLE.value].y,
                            landmarks[mp.solutions.pose.PoseLandmark.LEFT_ANKLE.value].z])

    ball_pos = get_ball_pos(frame)
    if ball_pos is None:
        return None

    # Get the width of the image
    width = frame.shape[1]

    left_foot[0] = left_foot[0] * width
    rel_dist = ball_pos[0] - left_foot[0]

    return rel_dist/scale



functions = {
    'shoulder_tilt': get_shoulder_tilt,
    'shoulder_abduction': get_shoulder_abduction,
    'shoulder_rotation': get_shoulder_rotation,
    'hip_shoulder_separation': get_hip_shoulder_separation,
    'elbow_flexion': get_elbow_flexion,
    'pelvic_tilt': get_pelvic_tilt,
    'wrist_angle': get_wrist_angle,
    'knee_flexion': get_knee_flexion,
    'dorsiflexion': get_ankle_dorsiflexion,
    'ball_pos': get_relative_ball_position,
    'left_shoulder_abduction': get_left_shoulder_abduction,
    'trunk_tilt': get_trunk_tilt,
}

class FrameAnalyser:
    '''
    class that analyses individual frames of a video
    to retrieve joint angles and other relevant information
    '''

    def __init__(self, frame):
        self.mp_pose = mp.solutions.pose
        self.pose = self.mp_pose.Pose(static_image_mode=True)
        self.mp_drawing = mp.solutions.drawing_utils
        self.frame = frame
        self.angles = {}
        self.scale = frame.shape[0] * SCALING_CONSTANT

    def analyse_frame(self):
        '''
        analyse a single frame of a video
        '''
        frame_rgb = cv2.cvtColor(self.frame, cv2.COLOR_BGR2RGB)
        results = self.pose.process(frame_rgb)
        if results:
            for key, function in functions.items():
                if key == 'ball_pos':
                    self.angles[key] = function(self.frame, results, self.scale)
                else:
                    self.angles[key] = function(results)
        else:
            print("No pose landmarks detected.")
        return self.angles

def check_hand_ball_separated( results, ball_pos, frame):
    '''
    Checks if the hand and ball are separated
    :param results: media pipe pose results
    :param ball_pos: tuple of ball position
    :param image_scale: scale of the image
    :return: true if hand and ball are separated
    '''
    # Get the position of the wrist
    wrist = results.pose_landmarks.landmark[mp.solutions.pose.PoseLandmark.LEFT_WRIST]
    wrist_pos = (wrist.x, wrist.y)

    height, width, _ = frame.shape
    wrist_pos = (int(wrist_pos[0] * width), int(wrist_pos[1] * height))
    # Assume if the ball position is not detected, the ball is not separated from the hand
    if ball_pos is None:
        return False

    distance = np.linalg.norm(np.array(wrist_pos) - np.array(ball_pos))

    if distance > 35 and distance < 75:
        return True

    return False
def get_ball_pos(frame):
    '''
    Get the position of the ball in the frame using OpenCV colour mask
    :param frame: frame to analyse
    :return: position of the ball
    '''
    # Convert the frame to HSV
    hsv = cv2.cvtColor(frame, cv2.COLOR_BGR2HSV)


    greenLower = (0, 206,120)
    greenUpper = (33, 255, 255)

    mask = cv2.inRange(hsv, greenLower, greenUpper)
    cnts, _ = cv2.findContours(mask.copy(), cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    centre = None
    if len(cnts) > 0:
        c = max(cnts, key=cv2.contourArea)
        ((x, y), radius) = cv2.minEnclosingCircle(c)
        M = cv2.moments(c)
        if M["m00"] != 0:
            centre = (int(M["m10"] / M["m00"]), int(M["m01"] / M["m00"]))
        return centre

if __name__ == '__main__':
    frame = cv2.imread('frame_551.jpg')
    pose = mp.solutions.pose
    results = pose.Pose().process(frame)
    height, width, _ = frame.shape