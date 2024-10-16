"""
This file contains the DataAnalyser class, which processes the data outputted from the
VideoAnalyser class.
"""
# import sys

from analysis.video_analyser import VideoAnalyser
from analysis.serve_constants import *


def check_measurement(measurement_type, val):
    """
    Checks if the measurement type is valid. This will perform checks on the value to make sure no errors have
    occurred. This function will return False if the measurement type is not valid and True otherwise.
    :param measurement_type: The measurement type to check.
    :param val: The value to check.
    :return: True if the measurement type is valid, False otherwise.
    """
    # temporary for testing
    if val > SRV_PART_MAX_REASONABLE_VALUE[measurement_type]:
        return False
    elif val < SRV_PART_MIN_REASONABLE_VALUE[measurement_type]:
        return False
    return True


def is_flagged(measurement_type, val):
    """
    Checks if the measurement type is flagged.
    :param measurement_type: The measurement type.
    :param val: The measurement value.
    :return: True if the measurement type is flagged, False otherwise.
    """
    if abs(val) >= FLAG * SRV_PART_WEIGHT[measurement_type]:
        return True
    return False


def percent_difference(optimal_val, val):
    """
    This function calculates the percent difference between the optimal value and val.

    :param optimal_val: The optimal value to be compared
    :param val: The data point to be compared to optimal_val. The percent difference is based
                off how far this value is from the optimal value.
    :return: A float representing the percent difference.
    """
    return abs(optimal_val - val) / optimal_val


def analyse_measurement(measurement_type, val):
    """
    This function analyses a single inputted measurement (val) to its
    respective optimal value and range defined by measurement type. This
    is done by finding the percent difference between the optimal value and
    the input. If it is outside the desired range it is then flagged, by adding
    or taking 1 from the result, depending on where the value falls out of range.

    :param measurement_type: A string constant that represents the measurement type
    :param val: The data point to be analysed
    :return: The processed value
    """

    # assume the value is valid and that error checking has already occurred

    ret_val = 0
    optimal_val = SRV_PART_OPTIMAL_VALUE[measurement_type]
    optimal_range = SRV_PART_OPTIMAL_RANGE[measurement_type]

    if measurement_type == SRV_LOAD_PELVIS_TILT or measurement_type == SRV_LOAD_SHOULDER_TILT:
        # has to be above optimal val

        if val > optimal_val:  # Above optimal value within optimal range
            ret_val = percent_difference(optimal_val, val)

            if val > optimal_val + optimal_range:  # Above optimal range
                ret_val += FLAG  # flag the value since out of range

        elif val < optimal_val:  # Above optimal value within optimal range
            ret_val = -1 * percent_difference(optimal_val, val)
            ret_val -= FLAG  # flag the value since out of range

    elif measurement_type == SRV_REL_BALL_POS:
        # As long as its in acceptable range do not flag
        if val > optimal_val + optimal_range:  # Above optimal range
            ret_val += FLAG  # flag the value since out of range
        elif val < optimal_val - optimal_range:  # Below optimal range
            ret_val -= FLAG  # flag the value since out of range

    else:  # for every other type apply general formula

        if val >= optimal_val:  # Above optimal value within optimal range
            ret_val = percent_difference(optimal_val, val)
            if ret_val >= FLAG:
                ret_val = 0.15

            if val > optimal_val + optimal_range:  # Above optimal range
                ret_val = percent_difference(optimal_val + optimal_range, val)
                ret_val += FLAG  # flag the value since out of range

        elif val < optimal_val:  # Above optimal value within optimal range
            ret_val = -1 * percent_difference(optimal_val, val)
            if abs(ret_val) >= FLAG:
                ret_val = -0.15

            if val < optimal_val - optimal_range:  # Below optimal range
                ret_val = -1 * percent_difference(optimal_val - optimal_range, val)
                ret_val -= FLAG  # flag the value since out of range

    return ret_val


class DataAnalyser:
    """
    This class contains functions that analyses the data that is outputted from
    the video from the VideoAnalyser class
    """

    def __init__(self, file_path: str, scale: int = 299, fps: int = 120):
        self.video_analyser = VideoAnalyser(file_path, scale, fps)
        self.video_analyser.get_key_frames()
        self.video_analyser.analyse_key_frames()
        self.data_points = self.video_analyser.get_formatted_data()
        self.serve_score = None
        self.processed_data_points = {}

        self.frame_validity_flags = {
            SRV_RELEASE: True,
            SRV_LOADING: True,
            SRV_COCKING: True,
            SRV_CONTACT: True
        }

        self.analyse_all_measurements()
        self.calculate_serve_score()
        self.velocity = self.video_analyser.get_top_speed()

    # For Testing purposes
    # def __init__(self, data):
    #
    #     self.data_points = data
    #     self.processed_data_points = {}
    #
    #     self.serve_score = None
    #
    #     self.analyse_all_measurements()
    #     self.calculate_serve_score()
    #
    #     self.frame_validity_flags = {
    #         SRV_RELEASE: True,
    #         SRV_LOADING: True,
    #         SRV_COCKING: True,
    #         SRV_CONTACT: True
    #     }

    def get_processed_data(self):
        """
        This function returns the processed data.

        :return: A dictionary containing the processed data with an ID mapping to its value.
        """
        return self.processed_data_points

    def get_serve_score(self):
        """
        This function returns the serve_score of the data.

        :return: A float containing the serve_score of the data.
        """
        return self.serve_score

    def analyse_all_measurements(self):
        """
        This function analyses every measurement from the video from the VideoAnalyser
        class by comparing each data point to its optimal value and range. This is then
        multiplied by its associated weighting and stored in self.processed_data_points. This
        will also perform a check to see if the measurement is valid to avoid an error. This
        will set the associated value in the self.frame_validity_flags dictionary.
        """
        for key, frame_constants in SRV_CONSTANTS.items():
            for data_type in frame_constants:
                if check_measurement(data_type, self.data_points[data_type]):
                    val = analyse_measurement(data_type, self.data_points[data_type])
                    self.processed_data_points[data_type] = SRV_PART_WEIGHT[data_type] * val
                else:
                    self.frame_validity_flags[key] = False

    def calculate_serve_score(self):
        """
        This function calculates the serve_score of the data. This is a representation of how "good" the serve is
        overall. This is based off the values in processed_data_points dictionary. This will be a percentage score.
        """
        # check if frame is valid, exclude if frame is valid
        total_weight = 0
        total_value = 0

        for key, frame_constants in SRV_CONSTANTS.items():
            for data_type in frame_constants:
                if self.frame_validity_flags[key]:
                    val = self.processed_data_points[data_type]
                    weight = SRV_PART_WEIGHT[data_type]
                    total_weight += weight
                    if is_flagged(data_type, val):
                        num = abs(val)
                        if num >= weight:   # Handles very large user mistakes. Don't add anything to total_val.
                            num = weight
                        total_value += weight - num
                    else:   # Not flagged
                        total_value += weight - abs(val)

        score = (total_value / total_weight) * 100
        if score < 40:
            score = 40
        self.serve_score = score

