from analysis.data_analyser import DataAnalyser
from analysis.serve import Serve
from analysis.frame_extractor import FrameExtractor
import json
from flask import Flask, jsonify, request
import os
from session import Session


app = Flask(__name__)
cache = {}

@app.route('/')
def home():
    return 'Welcome to the Tennis Serve Analysis API'

@app.route('/start')
def start():
    cache['session'] = Session()
    return 'Session started'

@app.route('/analyse/<file_path>')
def analyse(file_path: str):
    analyser = DataAnalyser(file_path)
    serve = Serve(analyser)

    cache['session'].add_serve(serve)
    return cache['session'].format_last_serve()

@app.route('/end')
def end():
    return cache['session'].format_session()

@app.route('/balltrack/<file_path>')
def handle_request(file_path: str):
    # Define the inputs dir
    inputs_dir = os.path.join(os.getcwd(), '../inputs')

    # Construct the full file path
    full_path = os.path.join(inputs_dir,file_path)

    # Check if file exits
    if os.path.isfile(full_path) and full_path.endswith('.mp4'):
        return track_ball(full_path)
    else:
        return f'Invalid file path ({file_path})'


def track_ball(file_path):
    tracker = FrameExtractor(file_path, fps=120)
    tracker.find_key_frames()
    top_speed = tracker.get_top_speed()
    return f'top speed is {top_speed:.2f} km/h'


if __name__ == '__main__':
    app.run(port=5000)