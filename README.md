# CuetFest2025-Preli - DevOps Hackathon Challenge

## 🚀 Overview

This is a containerized microservices e-commerce backend solution built for the CUET CSE Fest 2025 DevOps Hackathon. The project demonstrates modern DevOps practices including Docker containerization, multi-environment configuration, data persistence, and security best practices.

## Problem Statement

The backend setup consisting of:

- A service for managing products
- A gateway that forwards API requests

The system must be containerized, secure, optimized, and maintain data persistence across container restarts.

## Architecture

```
                    ┌─────────────────┐
                    │   Client/User   │
                    └────────┬────────┘
                             │
                             │ HTTP (port 5921)
                             │
                    ┌────────▼────────┐
                    │    Gateway      │
                    │  (port 5921)    │
                    │   [Exposed]     │
                    └────────┬────────┘
                             │
                    ┌────────┴────────┐
                    │                 │
         ┌──────────▼──────────┐      │
         │   Private Network   │      │
         │  (Docker Network)   │      │
         └──────────┬──────────┘      │
                    │                 │
         ┌──────────┴──────────┐      │
         │                     │      │
    ┌────▼────┐         ┌──────▼──────┐
    │ Backend │         │   MongoDB   │
    │(port    │◄────────┤  (port      │
    │ 3847)   │         │  27017)     │
    │[Not     │         │ [Not        │
    │Exposed] │         │ Exposed]    │
    └─────────┘         └─────────────┘
```

**Key Points:**

- Gateway is the only service exposed to external clients (port 5921)
- All external requests must go through the Gateway
- Backend and MongoDB should not be exposed to public network

## Project Structure

**DO NOT CHANGE THE PROJECT STRUCTURE.** The following structure must be maintained:

```
.
├── backend/
│   ├── Dockerfile
│   ├── Dockerfile.dev
│   └── src/
├── gateway/
│   ├── Dockerfile
│   ├── Dockerfile.dev
│   └── src/
├── docker/
│   ├── compose.development.yaml
│   └── compose.production.yaml
├── Makefile
└── README.md
```

## 🛠️ Technology Stack

- **Backend**: Node.js, Express.js, TypeScript
- **Gateway**: Node.js Express Gateway
- **Database**: MongoDB with data persistence
- **Containerization**: Docker & Docker Compose
- **Build Tool**: Make (for streamlined commands)

## ✨ Features Implemented

- ✅ Separate development and production Docker configurations
- ✅ Data persistence with MongoDB volumes
- ✅ Secure network isolation (only gateway exposed)
- ✅ Optimized Docker images with multi-stage builds
- ✅ Comprehensive Makefile for easy deployment
- ✅ Health check endpoints
- ✅ Environment-based configuration
- ✅ TypeScript for type safety

## 📦 Quick Start

### Prerequisites

- Docker and Docker Compose installed
- Make utility installed
- Git

### Development Setup

1. Clone the repository:

```bash
git clone https://github.com/sisayeedcse/CuetFest2025-Preli.git
cd CuetFest2025-Preli
```

2. Create `.env` file in the root directory:

```env
MONGO_INITDB_ROOT_USERNAME=admin
MONGO_INITDB_ROOT_PASSWORD=securepassword
MONGO_URI=mongodb://admin:securepassword@mongo:27017
MONGO_DATABASE=ecommerce
BACKEND_PORT=3847
GATEWAY_PORT=5921
NODE_ENV=development
```

3. Start development environment:

```bash
make dev-up
```

4. Check logs:

```bash
make dev-logs
```

### Production Deployment

```bash
# Build production images
make prod-build

# Start production environment
make prod-up

# View production logs
make prod-logs
```

## Environment Variables

Create a `.env` file in the root directory with the following variables (do not commit actual values):

```env
MONGO_INITDB_ROOT_USERNAME=
MONGO_INITDB_ROOT_PASSWORD=
MONGO_URI=
MONGO_DATABASE=
BACKEND_PORT=3847 # DO NOT CHANGE
GATEWAY_PORT=5921 # DO NOT CHANGE
NODE_ENV=
```

## 📝 Available Make Commands

### Development

- `make dev-up` - Start development environment
- `make dev-down` - Stop development environment
- `make dev-build` - Build development containers
- `make dev-logs` - View development logs
- `make dev-restart` - Restart development services
- `make backend-shell` - Open shell in backend container
- `make gateway-shell` - Open shell in gateway container
- `make mongo-shell` - Open MongoDB shell

### Production

- `make prod-up` - Start production environment
- `make prod-down` - Stop production environment
- `make prod-build` - Build production containers
- `make prod-logs` - View production logs

### Utilities

- `make health` - Check service health
- `make status` - Show running containers
- `make clean` - Remove containers and networks
- `make clean-all` - Remove everything including volumes

## Expectations (Open ended, DO YOUR BEST!!!)

- Separate Dev and Prod configs
- Data Persistence
- Follow security basics (limit network exposure, sanitize input)
- Docker Image Optimization
- Makefile CLI Commands for smooth dev and prod deploy experience (TRY TO COMPLETE THE COMMANDS COMMENTED IN THE Makefile)

**ADD WHAT EVER BEST PRACTICES YOU KNOW**

## Testing

Use the following curl commands to test your implementation.

### Health Checks

Check gateway health:

```bash
curl http://localhost:5921/health
```

Check backend health via gateway:

```bash
curl http://localhost:5921/api/health
```

### Product Management

Create a product:

```bash
curl -X POST http://localhost:5921/api/products \
  -H 'Content-Type: application/json' \
  -d '{"name":"Test Product","price":99.99}'
```

Get all products:

```bash
curl http://localhost:5921/api/products
```

### Security Test

Verify backend is not directly accessible (should fail or be blocked):

```bash
curl http://localhost:3847/api/products
```

## 🔒 Security Features

- MongoDB not exposed to external network
- Backend API only accessible through gateway
- Environment variables for sensitive data
- Network isolation using Docker networks
- Input sanitization implemented

## Submission Process

1. **Fork the Repository**

   - Fork this repository to your GitHub account
   - The repository must remain **private** during the contest

2. **Make Repository Public**

   - In the **last 5 minutes** of the contest, make your repository **public**
   - Repositories that remain private after the contest ends will not be evaluated

3. **Submit Repository URL**

   - Submit your repository URL at [arena.bongodev.com](https://arena.bongodev.com)
   - Ensure the URL is correct and accessible

4. **Code Evaluation**
   - All submissions will be both **automated and manually evaluated**
   - Plagiarism and code copying will result in disqualification

## Rules

- ⚠️ **NO COPYING**: All code must be your original work. Copying code from other participants or external sources will result in immediate disqualification.

- ⚠️ **NO POST-CONTEST COMMITS**: Pushing any commits to the git repository after the contest ends will result in **disqualification**. All work must be completed and committed before the contest deadline.

- ✅ **Repository Visibility**: Keep your repository private during the contest, then make it public in the last 5 minutes.

- ✅ **Submission Deadline**: Ensure your repository is public and submitted before the contest ends.

Good luck!

---

## 📊 Project Stats

- **Services**: 3 (Gateway, Backend, MongoDB)
- **Docker Images**: Optimized multi-stage builds
- **Network Architecture**: Secure microservices pattern
- **Data Persistence**: MongoDB volumes for data retention

## 👨‍💻 Author

**Sisay Eed**

- GitHub: [@sisayeedcse](https://github.com/sisayeedcse)
- Repository: [CuetFest2025-Preli](https://github.com/sisayeedcse/CuetFest2025-Preli)

## 📄 License

This project was created for the CUET CSE Fest 2025 DevOps Hackathon.
