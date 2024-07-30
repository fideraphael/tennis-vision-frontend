import cv2
import mediapipe as mp
import numpy as np

mp_drawing = mp.solutions.drawing_utils
mp_pose = mp.solutions.pose

combined_output_name = input("Enter the name of the combined output file: ")
print(f"Combined output file will be saved as {combined_output_name}.avi")
wireframe_output_name = input("Enter the name of the wireframe output file: ")
print(f"Wireframe output file will be saved as {wireframe_output_name}.avi")

# Start capturing video input from the webcam
cap = cv2.VideoCapture(0)

#Initialize the VideoCapture object
fourcc = cv2.VideoWriter_fourcc(*'XVID')
out = cv2.VideoWriter(f'outputs/{combined_output_name}.avi', fourcc, 22.0, (640*2, 480))
wireOut = cv2.VideoWriter(f'outputs/{wireframe_output_name}.avi', fourcc, 22.0, (640, 480))
# Initialize MediaPipe Pose
with mp_pose.Pose(min_detection_confidence=0.5, min_tracking_confidence=0.5) as pose:
    while cap.isOpened():
        ret, frame = cap.read()

        # If frame was not captured successfully, break the loop
        if not ret:
            break

        # Convert the BGR image to RGB
        image = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
        image.flags.writeable = False

        # Perform pose estimation
        results = pose.process(image)

        # Create a blank image
        blank_image = np.zeros(frame.shape, dtype=np.uint8)

        mp_drawing.draw_landmarks(blank_image, results.pose_landmarks, mp_pose.POSE_CONNECTIONS)

        # Concatenate the two images
        frame = np.concatenate((frame, blank_image), axis=1)

        # Write Frame to Output
        out.write(frame)
        wireOut.write(blank_image)

        #Display the frame
        cv2.imshow('Frame', frame)
        # Break the loop if 'q' is pressed
        if cv2.waitKey(10) & 0xFF == ord('q'):
            break

cap.release()
cv2.destroyAllWindows()