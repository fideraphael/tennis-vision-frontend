"""
This file contains the Serve class, which stores the data for each serve, outputted from the
DataAnalyser class.
"""
from analysis.serve_constants import *
# from data_analyser import *


def is_flagged(measurement_type, val):
    """
    Checks if the measurement type is flagged.
    """
    if abs(val) >= FLAG * SRV_PART_WEIGHT[measurement_type]:
        return True
    return False


def check_valid_serve(frame_validity_flags):
    """
    If more than half (2 or more) flags are set to be False then the serve is invalid and this will return False,
    otherwise it will return True.
    :param frame_validity_flags: A dictionary containing the flagged flags for each frame type.
    :return: A boolean indicating whether the serve is valid.
    """
    count = 0
    for val in frame_validity_flags.values():
        if not val:     # the value is false
            count += 1
    return count < 2


class Serve:
    """
    This class stores the data for each serve, outputted from the DataAnalyser class.
    This class can also format all the data in this class into one dictionary
    """

    def __init__(self, data_analyser):

        self.processed_data_points = data_analyser.processed_data_points
        self.serve_score = data_analyser.serve_score
        self.velocity = data_analyser.velocity
        self.flagged_data_points = {}
        self.not_flagged_data_points = {}
        self.formatted_data = {}

        self.is_frame_rel_valid = data_analyser.frame_validity_flags[SRV_RELEASE]
        self.is_frame_load_valid = data_analyser.frame_validity_flags[SRV_LOADING]
        self.is_frame_coc_valid = data_analyser.frame_validity_flags[SRV_COCKING]
        self.is_frame_con_valid = data_analyser.frame_validity_flags[SRV_CONTACT]

        self.is_valid_serve = check_valid_serve(data_analyser.frame_validity_flags)

        self.format_processed_data()

    def format_processed_data(self):
        """
        Formats all the data in this class into one dictionary. This will contain the serve score, velocity,
        all flagged data points (in order from highest to lowest) and all other data points that were not flagged
        (in order from highest to lowest).
        """
        flagged_data_points = []
        not_flagged_data_points = []
        for key, value in self.processed_data_points.items():
            if is_flagged(key, value):
                flagged_data_points.append([key, value])
                self.flagged_data_points[key] = value
            else:
                not_flagged_data_points.append([key, value])
                self.not_flagged_data_points[key] = value
        flagged_data_points.sort(
            key=lambda data_point: abs(data_point[1]),
            reverse=True
        )
        not_flagged_data_points.sort(
            key=lambda data_point: abs(data_point[1]),
            reverse=True
        )

        # Temporary keys for this dictionary
        self.formatted_data['flagged_data_points'] = flagged_data_points
        self.formatted_data['other_data_points'] = not_flagged_data_points
        self.formatted_data['serve_score'] = self.serve_score
        self.formatted_data['Velocity'] = self.velocity

        self.formatted_data['is_valid_serve'] = self.is_valid_serve
        self.formatted_data['release_frame_valid'] = self.is_frame_rel_valid
        self.formatted_data['load_frame_valid'] = self.is_frame_load_valid
        self.formatted_data['cocking_frame_valid'] = self.is_frame_coc_valid
        self.formatted_data['contact_frame_valid'] = self.is_frame_con_valid

    def get_formatted_processed_data(self):
        """
        This function returns the formatted data that contains the serve score, velocity and a list of all flagged data
        points (ordered from highest to lowest) and another list that contains all data points that were not flagged
        (ordered from highest to lowest).

        :return: A dictionary containing the formatted processed data. ID's mapping to serve score, velocity, flagged
                 data and another entry mapping to not flagged data.
        """
        return self.formatted_data

