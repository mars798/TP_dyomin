# User Management Application

A full-stack user management application built with Flask, PostgreSQL, Redis, and Nginx, orchestrated with Docker Compose.

## 🚀 Features

- **Backend**: Flask REST API with CORS support
- **Database**: PostgreSQL for persistent user storage
- **Cache**: Redis for request statistics
- **Frontend**: Modern HTML/CSS/JavaScript interface
- **Docker**: Complete containerization with health checks
- **Data Persistence**: Volumes for database and cache

## 📋 Prerequisites

- Docker (20.10.0 or higher)
- Docker Compose (1.29.0 or higher)
- Git (optional)

## 🛠️ Installation & Setup

1. **Clone the repository**

        git clone <repository-url>
        cd project

2. **Configure environment variables**

   The `.env` file is already configured with default values:

        POSTGRES_DB=userdb
        POSTGRES_USER=admin
        POSTGRES_PASSWORD=securepassword123
        POSTGRES_PORT=5432
        REDIS_PORT=6379
        BACKEND_PORT=5000
        FRONTEND_PORT=8080

3. **Start the application**

        docker-compose up -d

4. **Verify services are running**

        docker-compose ps

5. **Access the application**

   - Frontend: http://localhost:8080
   - Backend API: http://localhost:5000
   - API Documentation: http://localhost:5000/

## 📚 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Application information |
| GET | `/users` | List all users |
| POST | `/users` | Create a new user |
| GET | `/stats` | Request statistics |
| GET | `/health` | Health check |

### Example API Calls

**Get all users:**

        curl http://localhost:5000/users

**Create a new user:**

        curl -X POST http://localhost:5000/users \
          -H "Content-Type: application/json" \
          -d '{"name":"John Doe","email":"john@example.com"}'

**Get statistics:**

        curl http://localhost:5000/stats

## 🗄️ Database Schema

        CREATE TABLE users (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(100) UNIQUE NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );

## 🔧 Development

### Rebuilding services

        docker-compose up -d --build

### Viewing logs

   # All services
        docker-compose logs -f

   # Specific service
        docker-compose logs -f backend
        docker-compose logs -f frontend
        docker-compose logs -f db
        docker-compose logs -f redis

### Stopping services

        docker-compose down

### Stopping services and removing volumes (clean slate)

        docker-compose down -v

### Accessing PostgreSQL

        docker exec -it postgres_db psql -U admin -d userdb

### Accessing Redis

        docker exec -it redis_cache redis-cli

## 🏗️ Project Structure

    project/
    ├── .env                    # Environment variables
    ├── docker-compose.yml      # Docker Compose configuration
    ├── README.md               # This file
    ├── backend/
    │   ├── Dockerfile          # Backend build instructions
    │   ├── requirements.txt    # Python dependencies
    │   ├── app.py              # Flask application
    │   └── init.sql            # Database initialization
    └── frontend/
        ├── Dockerfile          # Frontend build instructions
        └── index.html          # Frontend application

## ✅ Health Checks

All services include health checks:
- **Database**: `pg_isready` command
- **Redis**: `redis-cli ping` command
- **Backend**: HTTP GET to `/health` endpoint

View health status:

        docker-compose ps

## 💾 Data Persistence

Data is persisted using Docker volumes:
- `postgres_data_volume`: PostgreSQL data files
- `redis_data_volume`: Redis data files

## 🔒 Security Notes

- Change default passwords in `.env` for production
- The application uses CORS for development - restrict in production
- Consider using secrets management for sensitive data
- Add rate limiting for production deployment

## 🐛 Troubleshooting

**Issue**: Services won't start
**Solution**: Check logs with `docker-compose logs -f`

**Issue**: Database connection refused
**Solution**: Ensure database is healthy: `docker-compose ps db`

**Issue**: CORS errors
**Solution**: Verify backend is running: `curl http://localhost:5000/health`

**Issue**: Data not persisting
**Solution**: Check volumes: `docker volume ls`

## 📊 Testing

Test the application manually:
1. Open http://localhost:8080
2. Create users using the form
3. View users list
4. Check statistics
5. Verify data persists after restart: `docker-compose restart`

## 🚢 Production Considerations

For production deployment:
1. Use environment-specific `.env` files
2. Implement SSL/TLS termination
3. Add load balancing
4. Implement rate limiting
5. Use secrets management
6. Add monitoring and logging
7. Regular backups of volumes

## 📝 License

This project is created for educational purposes as part of a Docker Compose assignment.

## 👥 Contributors

- Pavel

## 🙏 Acknowledgments

- Flask documentation
- Docker documentation
- PostgreSQL documentation
- Redis documentation