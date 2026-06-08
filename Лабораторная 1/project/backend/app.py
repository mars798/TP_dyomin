from flask import Flask, jsonify
from flask_cors import CORS  # Добавить эту строку
import redis
import psycopg2
import os

app = Flask(__name__)
CORS(app)  # Добавить эту строку

redis_client = redis.Redis(
    host=os.getenv('REDIS_HOST', 'redis'),
    port=6379,
    decode_responses=True
)

@app.route('/')
def home():
    return jsonify({'message': 'Backend is running'})

@app.route('/counter')
def counter():
    count = redis_client.incr('page_views')
    return jsonify({'page_views': count})

@app.route('/db-check')
def db_check():
    try:
        conn = psycopg2.connect(
            host=os.getenv('DB_HOST', 'db'),
            database=os.getenv('DB_NAME', 'appdb'),
            user=os.getenv('DB_USER', 'postgres'),
            password=os.getenv('DB_PASSWORD', 'secret')
        )
        cursor = conn.cursor()
        cursor.execute('SELECT version();')
        version = cursor.fetchone()[0]
        cursor.close()
        conn.close()
        return jsonify({'db_status': 'connected', 'version': version})
    except Exception as e:
        return jsonify({'db_status': 'error', 'message': str(e)}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)