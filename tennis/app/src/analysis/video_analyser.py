import analysis.frame_extractor
import analysis.frame_analyser
from analysis.serve_constants import *
import cv2
class VideoAnalyser:
    def __init__(self, file_path: str, scale: int = 299, fps: int = 120):
        self.file_path = file_path
        self.scale = scale
        self.fps = fps
        self.key_frames = {}
        self.key_frame_data = {}
        self.top_speed = None

    def get_key_frames(self):
        """
        Gets the frame numbers of the key frames from the extractor, stores the frames in the dict
        """
        tracker = analysis.frame_extractor.FrameExtractor(self.file_path, self.fps)
        tracker.find_key_frames()
        frame_numbers = tracker.get_key_frames()
        print(frame_numbers)
        self.top_speed = tracker.get_top_speed()
        cap = cv2.VideoCapture(self.file_path)
        if not cap.isOpened():
            print(f"Error: Unable to read video from {self.file_path}")
            return None
        for key, frame_number in frame_numbers.items():
            cap.set(cv2.CAP_PROP_POS_FRAMES, frame_number)
            ret, frame = cap.read()
            if not ret:
                print(f"Error: Unable to read frame {frame_number}")
                continue
            self.key_frames[key] = frame
        cap.release()

    def analyse_key_frames(self):
        """
        Analyses the key frames to extract data
        """
        count = 0
        for key, frame in self.key_frames.items():
            analyser = analysis.frame_analyser.FrameAnalyser(frame)
            data = analyser.analyse_frame()
            self.key_frame_data[key] = data

    def get_key_frame_data(self, key=None):
        '''
        Returns the data for the specified key frame, or all key frames if no key is specified
        :param key: key frame to return data for
        :return: key frame data
        '''
        if key:
            return self.key_frame_data[key]
        else:
            return self.key_frame_data

    def get_formatted_data(self):
        '''
        Returns the data flattened to one dimension for data_analysis
        :return: flattened DICT
        '''

        key_map= {
            'release': {
                SRV_REL_BALL_POS: 'ball_pos',
                SRV_REL_BALL_ANGLE: 'left_shoulder_abduction',
            },
            'ball_apex': {
                SRV_LOAD_SHOULDER_TILT: 'shoulder_tilt',
                SRV_LOAD_PELVIS_TILT: 'pelvic_tilt',
                SRV_LOAD_ROTATION: 'hip_shoulder_separation',
                SRV_LOAD_LEG: 'knee_flexion'
            },
            'cockback': {
                SRV_COC_SHOULDER_ABDUCTION: 'shoulder_abduction',
                SRV_COC_SHOULDER_EXTERNAL_ROTATION: 'shoulder_rotation',
                SRV_COC_ELBOW_FLEXION: 'elbow_flexion',
                SRV_COC_WRIST: 'wrist_angle'
            },
            'contact': {
                SRV_CON_TRUNK: 'trunk_tilt',
                SRV_CON_ABDUCTION: 'shoulder_abduction',
                SRV_CON_WRIST: 'wrist_angle',
                SRV_CON_ELBOW_FLEXION: 'elbow_flexion'
            }
        }
        formatted_data = {}
        for key, data in self.key_frame_data.items():
            for measurement, mapping in key_map[key].items():
                if mapping in data.keys():
                    formatted_data[measurement] = data[mapping]
                else:
                    formatted_data[measurement] = None
        return formatted_data

    def get_top_speed(self):
        return self.top_speed

if __name__ == '__main__':
    analyser = VideoAnalyser("../inputs/Serve_Side.mp4")
    analyser.get_key_frames()
    analyser.analyse_key_frames()
    print(analyser.get_formatted_data())