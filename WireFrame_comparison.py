from time import sleep

import cv2
import mediapipe as mp
import numpy as np

videoOne = input("Enter the path of the first video: ")
videoTwo = input("Enter the path of the second video: ")


# Open Video Files
cap1 = cv2.VideoCapture(videoOne)
cap2 = cv2.VideoCapture(videoTwo)

# Check if the video files were opened successfully
if not cap1.isOpened() or not cap2.isOpened():
    print("Error: Could not open video files.")
    exit()

# Read the video files
while cap1.isOpened() and cap2.isOpened():
    ret1, frame1 = cap1.read()
    ret2, frame2 = cap2.read()

    # If frames were not captured successfully, break the loop
    if not ret1 or not ret2:
        cap1.set(cv2.CAP_PROP_POS_FRAMES, 0)
        ret1, frame1 = cap1.read()
        cap2.set(cv2.CAP_PROP_POS_FRAMES, 0)
        ret2, frame2 = cap2.read()
    # resize the frames if needed
    frame1 = cv2.resize(frame1, (640, 480))
    frame2 = cv2.resize(frame2, (640, 480))

    # Convert the BGR image to RGB
    frame1 = cv2.cvtColor(frame1, cv2.COLOR_BGR2RGB)

    # Overlay the two frames
    overlay = cv2.addWeighted(frame1, 0.5, frame2, 0.5, 0)

    # Display the overlayed frame
    cv2.imshow('Overlay', overlay)

    sleep(0.03)
    # Break the loop if 'q' is pressed
    if cv2.waitKey(10) & 0xFF == ord('q'):
        break

cap1.release()
cap2.release()

cv2.destroyAllWindows()