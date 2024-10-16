from collections import deque
import cv2
import mediapipe as mp
import numpy as np
from analysis.serve_constants import SCALING_CONSTANT
from analysis.frame_analyser import get_shoulder_rotation

class FrameExtractor:
    def __init__(self, input_file_path, fps=30):
        self.input_file_path = input_file_path
        self.height_scale = None
        self.tail_length = 50
        self.greenLower = (0, 206, 120)
        self.greenUpper = (33, 255, 255)
        self.pts = deque(maxlen=self.tail_length)
        self.top_speed = [0, 0]
        self.ball_apex = ((0, 0), None)
        self.release_frame = None
        self.max_shoulder_rotation = (0, None)
        self.cockback_found = False
        self.fps = fps
        self.frames = []
        self.rising = False

    def find_key_frames(self):
        cap = cv2.VideoCapture(self.input_file_path)
        pose = mp.solutions.pose.Pose()

        prev_center = None
        frame_count = 0
        frames_not_tracked = 0

        while cap.isOpened():
            ret, frame = cap.read()
            if not ret:
                break

            self._update_height_scale(frame)
            mask = self._create_ball_mask(frame)
            center, radius = self._find_ball_contour(mask)

            if center is not None:
                self._process_ball_movement(center, radius, prev_center, frame_count, frames_not_tracked, frame, pose)
                prev_center = center
                frames_not_tracked = 0
            else:
                frames_not_tracked += 1

            frame_count += 1

        self._cleanup(cap, pose)

    def _update_height_scale(self, frame):
        if self.height_scale is None:
            self.height_scale = frame.shape[0] * SCALING_CONSTANT

    def _create_ball_mask(self, frame):
        hsv = cv2.cvtColor(frame, cv2.COLOR_BGR2HSV)
        mask = cv2.inRange(hsv, self.greenLower, self.greenUpper)
        mask = cv2.erode(mask, None, iterations=2)
        mask = cv2.dilate(mask, None, iterations=2)
        return mask

    def _find_ball_contour(self, mask):
        cnts, _ = cv2.findContours(mask.copy(), cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
        if len(cnts) > 0:
            c = max(cnts, key=cv2.contourArea)
            ((x, y), radius) = cv2.minEnclosingCircle(c)
            M = cv2.moments(c)
            center = (int(M["m10"] / M["m00"]), int(M["m01"] / M["m00"]))
            return center, radius
        return None, None

    def _process_ball_movement(self, center, radius, prev_center, frame_count, frames_not_tracked, frame, pose):
        if radius > 5:
            if self.release_frame:
                self._check_ball_apex(center, prev_center, frame_count, frames_not_tracked)
            self._handle_pose_estimation(frame, center, frame_count, pose)
            self._update_top_speed(center, prev_center, frame_count, frames_not_tracked)

    def _check_ball_apex(self, center, prev_center, frame_count, frames_not_tracked):
        if prev_center is not None:
            horizontal_velocity = center[0] - prev_center[0]
            vertical_velocity = center[1] - prev_center[1]
            ball_pos = np.array(center) / self.height_scale
            if abs(vertical_velocity) > abs(horizontal_velocity) and vertical_velocity < 0:
                self.rising = True
            else:
                if self.rising:
                    self.ball_apex = (ball_pos, frame_count - frames_not_tracked-1)
                    self.rising = False

    def _handle_pose_estimation(self, frame, center, frame_count, pose):
        if self.release_frame is None or not self.cockback_found:
            results = pose.process(frame)
            if results.pose_landmarks is not None:
                if self.release_frame is None and self.check_hand_ball_separated(results, center, frame):
                    self.release_frame = frame_count - 1
                if self.ball_apex[1] is not None and frame_count > self.ball_apex[1] + 15:
                    shoulder_rotation = get_shoulder_rotation(results)
                    if shoulder_rotation > self.max_shoulder_rotation[0]:
                        self.max_shoulder_rotation = (shoulder_rotation, frame_count - 3)

    def _draw_ball_trajectory(self, frame, center, radius, prev_center):
        cv2.circle(frame, (int(center[0]), int(center[1])), int(radius), (0, 255, 255), 2)
        cv2.circle(frame, center, 5, (0, 0, 255), -1)
        if prev_center is not None:
            cv2.line(frame, prev_center, center, (0, 0, 255), 2)
        self.pts.appendleft(center)

    def _update_top_speed(self, center, prev_center, frame_count, frames_not_tracked):
        if prev_center is not None:
            speed = np.linalg.norm(np.array(center) - np.array(prev_center))
            if speed > self.top_speed[0]:
                if frames_not_tracked > 0:
                    speed /= frames_not_tracked
                self.top_speed = [speed, frame_count - frames_not_tracked]

    def _cleanup(self, cap, pose):
        cap.release()
        cv2.destroyAllWindows()
        pose.close()
        self.top_speed[0] = self.top_speed[0] / self.height_scale * self.fps * 3.6

    def check_hand_ball_separated(self, results, ball_pos, frame):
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

        #Upper bounds added to account for the error in the model
        if distance > 60 and distance < 100:
            return True

        return False

    def get_key_frames(self):
        return {"release": self.release_frame,
                "cockback": self.max_shoulder_rotation[1],
                "ball_apex": self.ball_apex[1],
                "contact": self.top_speed[1]}

    def get_top_speed(self):
        return self.top_speed[0]

if __name__ == "__main__":
    video_path = "../inputs/Serve_Side.mp4"
    ball_tracker = FrameExtractor(video_path, fps=120)
    speed = ball_tracker.find_key_frames()
    print(ball_tracker.get_top_speed())
