from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return '<h1>Python Flask Site - Port 5000 - AWS EC2</h1>'

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
