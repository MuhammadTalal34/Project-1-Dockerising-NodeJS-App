# Project-1-Dockerising-NodeJS-App
# Dockerising a Node.js Application

A lightweight, production-ready Docker setup for a Node.js application built on `node:24-alpine`.

## Features

- **Lightweight Base Image:** Uses `node:24-alpine` to keep image size and security footprint small.
- **Fast Layer Caching:** Copies `package*.json` and runs `npm ci --omit=dev` before copying application source code.
- **Non-Root Execution:** Runs the application under the restricted `node` user (`USER node`) with proper file ownership (`--chown=node:node`).
- **Clean Build Context:** Excludes `node_modules`, `.env`, and `.git` via `.dockerignore`.

## Project Structure

```text
.
├── Dockerfile
├── .dockerignore
├── .gitignore
├── index.js
├── package.json
└── package-lock.json
```

## Getting Started

### Prerequisites

- [Docker](https://docker.com) installed on your machine
- Node.js (optional, only if running locally without Docker)

### 1. Clone the Repository

```bash
git clone https://github.com
cd Project-1-Dockerising-NodeJS-App
```

### 2. Build the Docker Image

```bash
docker build -t my-node-app .
```

### 3. Run the Container

**Standard run:**
```bash
docker run -p 3000:3000 my-node-app
```

**With environment variables (`.env`):**
```bash
docker run -p 3000:3000 --env-file .env my-node-app
```

Once running, the app is accessible at `http://localhost:3000`.

## Useful Docker Commands

| Action | Command |
| :--- | :--- |
| Run in background (detached) | `docker run -d -p 3000:3000 --name node-container my-node-app` |
| View container logs | `docker logs -f node-container` |
| Stop the container | `docker stop node-container` |
| Remove the container | `docker rm node-container` |
| Check image size | `docker images my-node-app` |
