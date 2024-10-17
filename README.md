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
To get started with the Flutter project, you need to ensure a few things:

##### 1. Install Flutter:
First, make sure Flutter is installed on your system. You can follow the official documentation for installation here: [Flutter Install Guide](https://docs.flutter.dev/get-started/install). This guide covers everything from downloading the Flutter SDK to setting up your system path.

##### 2. Install a Compatible IDE:
You'll also need a compatible Integrated Development Environment (IDE). Two popular options are:

- Android Studio: Install the Flutter plugin in Android Studio. This will provide you with the necessary tools to develop Flutter applications.

- Visual Studio Code (VS Code): Install the Flutter extension in VS Code, which makes it easy to run and debug Flutter applications.

The installation and setup of the IDE, along with Flutter integration, is well documented in the official installation guide linked above.

##### 3. Open the Project in Your IDE:
Once you've installed Flutter and your chosen IDE, open the Flutter project within the environment. Navigate to the project's directory. In this case, you will be working within the tennis directory.
There are two options to open this repository:

You can either download this repository to your computer

OR

You can clone this repository by typing this command within the IDE's terminal:
```bash
git clone https://github.com/OllieV344/TheUQVisonariesFrontEnd
```
##### 4. Navigate to the Tennis Directory:
Open the terminal in your IDE and change to the tennis directory by running the following command:

Copy code:
```bash
cd .\tennis\
```
Explanation:
This command tells the terminal to change the working directory to tennis, which is where the Flutter project files are located.

##### 5. Install Flutter Dependencies:
Once inside the tennis directory, you need to install the necessary dependencies for the project. This can be done by running the following command:

Copy code:
```bash
flutter pub get
```

Explanation:
This command fetches all the packages listed in the pubspec.yaml file. These packages include Flutter libraries and third-party dependencies required by the project. Think of it as downloading all the external code the project relies on.

##### 6. Run the Application:
Finally, to run the Flutter application, use the following command:

Copy code:
```bash
flutter run
```

Explanation:
This command compiles the Flutter project and launches the application on a connected device or emulator. It will use the configuration defined in the main.dart file to display the application.

## 🚀 How to use
The app is easy to use. When the app is opened the home page has the option to start a session, once clicked the user is guided with the set up. The app will help the user get in the correct position and then will prompt the user to start their serve. It is assumed that the user has a tripod or a method of proping their phone up to record the video.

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
