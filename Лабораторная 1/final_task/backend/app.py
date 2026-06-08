from flask import Flask, request, jsonify
from flask_cors import CORS
import psycopg2
from psycopg2.extras import RealDictCursor
import redis
import os
import time
from datetime import datetime

app = Flask(__name__)
CORS(app)

# Database connection parameters
DB_PARAMS = {
    'host': os.getenv('DB_HOST', 'db'),
    'port': os.getenv('DB_PORT', '5432'),
    'database': os.getenv('DB_NAME', 'userdb'),
    'user': os.getenv('DB_USER', 'admin'),
    'password': os.getenv('DB_PASSWORD', 'securepassword123')
}

# Redis connection
redis_client = redis.Redis(
    host=os.getenv('REDIS_HOST', 'redis'),
    port=int(os.getenv('REDIS_PORT', 6379)),
    decode_responses=True,
    socket_connect_timeout=5
)

def get_db_connection():
    """Create a database connection with retry logic"""
    max_retries = 5
    retry_delay = 2
    
    for attempt in range(max_retries):
        try:
            conn = psycopg2.connect(**DB_PARAMS)
            return conn
        except psycopg2.OperationalError as e:
            if attempt == max_retries - 1:
                raise e
            time.sleep(retry_delay)

def init_redis_stats():
    """Initialize Redis statistics if not present"""
    if not redis_client.exists('total_requests'):
        redis_client.set('total_requests', 0)
    if not redis_client.exists('users_created'):
        redis_client.set('users_created', 0)

# Initialize Redis stats on startup
init_redis_stats()

@app.route('/health', methods=['GET'])
def health():
    """Health check endpoint"""
    return jsonify({'status': 'healthy', 'timestamp': datetime.now().isoformat()})

@app.route('/', methods=['GET'])
def home():
    """Application information endpoint"""
    # Increment total requests counter
    redis_client.incr('total_requests')
    
    return jsonify({
        'name': 'User Management API',
        'version': '1.0.0',
        'description': 'A simple user management application with Flask, PostgreSQL, and Redis',
        'endpoints': {
            'GET /': 'This information',
            'GET /users': 'List all users',
            'POST /users': 'Create a new user',
            'GET /stats': 'Request statistics',
            'GET /health': 'Health check'
        }
    })

@app.route('/users', methods=['GET'])
def get_users():
    """Get all users from database"""
    # Increment total requests counter
    redis_client.incr('total_requests')
    
    conn = None
    try:
        conn = get_db_connection()
        cursor = conn.cursor(cursor_factory=RealDictCursor)
        cursor.execute('SELECT id, name, email, created_at FROM users ORDER BY created_at DESC')
        users = cursor.fetchall()
        cursor.close()
        
        return jsonify({
            'status': 'success',
            'count': len(users),
            'users': users
        })
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500
    finally:
        if conn:
            conn.close()

@app.route('/users', methods=['POST'])
def create_user():
    """Create a new user"""
    # Increment total requests counter
    redis_client.incr('total_requests')
    
    data = request.get_json()
    
    if not data or 'name' not in data or 'email' not in data:
        return jsonify({'status': 'error', 'message': 'Name and email are required'}), 400
    
    conn = None
    try:
        conn = get_db_connection()
        cursor = conn.cursor(cursor_factory=RealDictCursor)
        
        cursor.execute(
            'INSERT INTO users (name, email) VALUES (%s, %s) RETURNING id, name, email, created_at',
            (data['name'], data['email'])
        )
        
        new_user = cursor.fetchone()
        conn.commit()
        cursor.close()
        
        # Increment users created counter
        redis_client.incr('users_created')
        
        return jsonify({
            'status': 'success',
            'message': 'User created successfully',
            'user': new_user
        }), 201
    except psycopg2.IntegrityError:
        return jsonify({'status': 'error', 'message': 'Email already exists'}), 409
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500
    finally:
        if conn:
            conn.close()

@app.route('/stats', methods=['GET'])
def get_stats():
    """Get request statistics from Redis"""
    try:
        total_requests = int(redis_client.get('total_requests') or 0)
        users_created = int(redis_client.get('users_created') or 0)
        
        return jsonify({
            'status': 'success',
            'statistics': {
                'total_requests': total_requests,
                'users_created': users_created,
                'timestamp': datetime.now().isoformat()
            }
        })
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)