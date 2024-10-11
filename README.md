# The-UQ-Visionaries
Repo for the UQ Visionaries DECO3801 Project

Project: 23S: Assistive Tennis Coaching Platform for Beginners

This project is an accessible tennis coaching application for beginners that utilises computer-vision methods and provides user-friendly feedback.

## 🔍️ Project Description
The project is broken down into two sections. Backend and Frontend. The backend is built to be a python based flask app that can be queried from the Frontend to process video input and output necessary text feedback and numerical results. OpenCV and Mediapipe are utilised to process the video into sets of datapoints which can be used to calculate necessary body angles and positions. This is run through a data analysis algorithm to identify possible improvements. These improvements are converted to text based feedback that is sent to the front end. The Frontend provides a platform to capture the video (to send to the Backend) and allow the information to be displayed in a user-friendly way. The Frontend provides an easy to use interface with a selection of features for a user to use.
### Features

##### Immediate feedback page
- This provides the most important thing for the user to adjust. 
- This also displays the user's serve score and velocity for their serve.
##### Detailed feedback page  
- This provides a detailed breakdown of every component of their serve. This is seperated from the immediate feedback to not overwhelm the user with too much information.
##### Session review
- This is a summary of the session which lets the user know how they went.
##### Session history
- The session history provides the user access to all previous serve attempts for their own review.
##### Audio feedback
- This feature reads the immediate feedback to the user like a real coach would.    
##### Visual aids
- Every piece of feedback will accompany a visual aid so the user can better understand the feedback
    
## 📦 Installation
For installation, all that is needed is for the computer to have Flutter installed and have access to a compatible IDE. For example Android Studio with the Flutter plugin or Visual Studio Code with the Flutter extension. The installation and setup of the IDE and Flutter are well documented here:
https://docs.flutter.dev/get-started/install

Once the project is open within the environment, the user must be within the tennis directory, to change directories, in the terminal type:
```python
cd .\tennis\
```
Once in this directory, simply type:
```python
flutter pub get
```
and then:
```python
flutter run
```

## 🚀 How to use
The app is easy to use. When the app is opened the home page has the option to start a session, once clicked the user is guided with the set up. The app will help the user get in the correct position and then will prompt the user to start their serve. 

The app will then give verbal feedback and allow the user to read their feedback and start the next serve when ready. Once the user is done, they can finish the session and receive a session review.
Previous sessions can be accessed at any time as well.

## ⚙️ Technology Used
Flutter (with Dart)
https://flutter.dev/

MediaPipe (v0.10.14)
https://chuoling.github.io/mediapipe/

OpenCV 
https://opencv.org/

Flask
https://flask.palletsprojects.com/en/3.0.x/
