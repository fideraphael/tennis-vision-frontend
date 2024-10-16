"""
This file contains the Session class, which stores the data for each serve (in a serve object) for a given session, that
was outputted from the DataAnalyser class. This also has the ability to compare two different serves.
"""
from analysis.serve_constants import *


def initialise_improvements():
    """
    Initialises the improvements dictionary to set every section of the serve to None
    :return: improvements dictionary with all keys mapped to None
    """
    improvements = {
        SRV_REL_BALL_POS: None,
        SRV_REL_BALL_ANGLE: None,
        SRV_LOAD_SHOULDER_TILT: None,
        SRV_LOAD_PELVIS_TILT: None,
        SRV_LOAD_ROTATION: None,
        SRV_LOAD_LEG: None,
        SRV_COC_SHOULDER_EXTERNAL_ROTATION: None,
        SRV_COC_SHOULDER_ABDUCTION: None,
        SRV_COC_ELBOW_FLEXION: None,
        SRV_COC_WRIST: None,
        SRV_CON_TRUNK: None,
        SRV_CON_ABDUCTION: None,
        SRV_CON_WRIST: None,
        SRV_CON_ELBOW_FLEXION: None
    }
    return improvements


def initialise_working_on():
    """
    Initialises the working_on dictionary to map every section of the serve to False
    :return: working_on dictionary with all keys mapped to False
    """
    working_on = {
        SRV_REL_BALL_POS: False,
        SRV_REL_BALL_ANGLE: False,
        SRV_LOAD_SHOULDER_TILT: False,
        SRV_LOAD_PELVIS_TILT: False,
        SRV_LOAD_ROTATION: False,
        SRV_LOAD_LEG: False,
        SRV_COC_SHOULDER_EXTERNAL_ROTATION: False,
        SRV_COC_SHOULDER_ABDUCTION: False,
        SRV_COC_ELBOW_FLEXION: False,
        SRV_COC_WRIST: False,
        SRV_CON_TRUNK: False,
        SRV_CON_ABDUCTION: False,
        SRV_CON_WRIST: False,
        SRV_CON_ELBOW_FLEXION: False
    }
    return working_on


def compare_two_serves(serve1, serve2, prev_improvements):
    """
    Compares two serves to see how the user has improved. Serve2 is being compared to serve1. This function will
    compare each value from serve2 to serve1 to see if serve2 has improved over serve1. This compares the serve
    scores, the value associated with each data point of the serve and the previous improvements.

    :param serve1: The "previous" serve that serve2 is being compared to, to see if serve2 has improved over serve1.
    :param serve2: The "current" serve that is being compared to serve1, to see if serve2 has improved over serve1.
    :param prev_improvements: A list of previous improvements that were found for serve1, to see what the player is
                              trying to improve.
    :return: (serve_score_improved, improvements, working_on).
        serve_score_improved (bool): whether the overall serve has improved
        improvements (dict): Maps each serve part to improvement status (big/small/no improvement, or
                             overshooting and falling in the flagged range but of opposite signage)
        working_on (dict): Maps each serve part to a bool to represent what's being worked on
                           (True if in both previous and current improvements)
    """

    improvements = initialise_improvements()

    working_on = initialise_working_on()

    serve_score_improved = True
    if serve1.serve_score > serve2.serve_score:
        serve_score_improved = False

    for key, data_point in serve1.flagged_data_points.items():
        value = 0
        # is what was wrong in serve1 also what is wrong in serve2?
        if key in serve2.flagged_data_points.keys():
            # this is still flagged, has it improved?
            if abs(serve1.flagged_data_points[key]) > abs(serve2.flagged_data_points[key]):
                # This has improved
                # This means they listened to the feedback, this should be rewarded

                # If the player has improved by over adjusting (going from negative to positive or vice versa)
                if serve1.flagged_data_points[key] * serve2.flagged_data_points[key] < 0:
                    # One of them is negative
                    improvements[key] = SMALL_OVER_ADJUSTMENT
                else:
                    improvements[key] = SMALL_IMPROVEMENT

            else:
                # this has not improved
                # If the player has over adjusted (going from negative to positive or vice versa), this should be
                # rewarded as feedback was taken in
                if serve1.flagged_data_points[key] * serve2.flagged_data_points[key] < 0:
                    # One of them is negative
                    improvements[key] = BIG_OVER_ADJUSTMENT
                else:
                    improvements[key] = NO_IMPROVEMENT

        else:
            # this has improved greatly and is no longer flagged
            improvements[key] = BIG_IMPROVEMENT

    # are they working on this? Previously improved?
    if prev_improvements[0] is not None:
        for key, data_point in prev_improvements[1].items():
            if data_point is not None:
                # compare to current improvements
                if improvements[key] is not None:
                    # both have been improved upon in some way
                    working_on[key] = True

    return serve_score_improved, improvements, working_on


class Session:
    """
    This class stores the data for each serve (in a serve object) for a given session, that was outputted from the
    DataAnalyser class. This also has the ability to compare two different serves.
    """

    def __init__(self):
        self.session_data = []
        self.improvement_data = []
        self.working_on_data = []

    def add_serve(self, serve):
        """
        Adds the inputted serve to the session data. If the serve is invalid it will not be added to the object. If
        it is invalid it won't be added and it will return False. Otherwise, it will add it to the session data and
        return true.
        :param serve: Serve object to be added.
        :return: True if the serve was added, False otherwise.
        """
        # return true or false based on if this is successful
        if serve.is_valid_serve:
            self.session_data.append(serve)
            return True
        return False

    def compare_last_two_serves(self):
        """
        Compares two serves to see how the user has improved. This function will compare each value from the last serve
        to the serve before that to see if the current serve has improved over the previous serve.
        :return: Returns None if there has been an error with this function being called when there is zero entries. It
                 will return 1 otherwise
        """
        num_entries = len(self.session_data)
        if num_entries == 0:
            # error -> No entries
            return None
        elif num_entries == 1:
            self.improvement_data.append([None, initialise_improvements()])
            self.working_on_data.append(initialise_working_on())

        else:
            serve_score_improved, improvements, working_on = (
                compare_two_serves(self.session_data[-2], self.session_data[-1], self.improvement_data[-1]))
            self.improvement_data.append([serve_score_improved, improvements])  # first two elements
            self.working_on_data.append(working_on)

        return 1

    def format_last_serve(self):
        """
        Formats the last serve in a way for the front end to use.
        :return: A dictionary mapping a key to sets of data for the front end.
        """
        # get last serve
        last_serve = self.session_data[-1]
        formatted_last_serve = last_serve.get_formatted_processed_data()

        if self.compare_last_two_serves() is None:
            # this is an error
            # there are no entries
            # this will not populate improvement_data or working_on_data
            return

        last_improvements = self.improvement_data[-1]
        last_working_on = self.working_on_data[-1]

        # edge case -> no entries
        # edge case -> one entry

        # get serve.get_formatted_data()
        last_serve.format_processed_data()
        formatted_last_serve = last_serve.get_formatted_processed_data()
        # How to format improvements?
        formatted_last_improvements = []
        formatted_last_working_on = []

        if last_improvements[0] is None:
            # edge case of only having one serve...
            # values are all None
            # the below looping will not work...
            formatted_last_improvements = None
            formatted_last_working_on = None
            formatted_last_serve['serve_improved'] = False

        else:
            # valid
            for key, value in last_improvements[1].items():
                formatted_last_improvements.append([key, value])
            # Give working on list as well.
            # put the true false value in here for them to know what sections are valid/invalid
            for key, value in last_working_on.items():
                formatted_last_working_on.append([key, value])

            formatted_last_serve['serve_improved'] = last_improvements[0]

        formatted_last_serve['improvements'] = formatted_last_improvements
        formatted_last_serve['working_on'] = formatted_last_working_on

        return formatted_last_serve


    def format_session(self):
        """
        Formats the session data in a way for the front end to use. This will process the serve data into a summary
        for the front end to output to the user.
        """
        # Temporary until implementation
        return None