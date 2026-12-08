from flask import Flask, jsonify
import datetime
import socket
#now = datetime.datetime.now()

app = Flask(__name__)


@app.route('/api/v1/info')
def info():
    return jsonify({
        'time': datetime.datetime.now().strftime("%I:%M%p on %B %d, %Y"),
        'hostname': socket.gethostname(),
        'message': 'You are doing great, human !',
        'message': 'Go, Ricky go !!!!!!!!? ;-) <3',
        'deployed_on': 'kubernetes'

    })

@app.route('/api/v1/healtz')

def healtz():
    return jsonify({'status': 'up'}), 200

if __name__  == '__main__':
    app.run(host="0.0.0.0")


# '/api/v1/details'
# '/api/v1/healtz'
