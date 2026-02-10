# 🎶 Web Harmonium

A Next.js web application containerized using Docker for easy development and production deployment.

> **Attribution**
> 
> The original application source code is taken from:  
> https://github.com/MrAkbari91/web-harmonium  
>  
> This repository focuses on **Dockerizing the application**.  
> No changes have been made to the core application logic.

---

## 🚀 Tech Stack

- ⚛️ Next.js
- 🟢 Node.js 18 (LTS)
- 🐳 Docker
- 🪶 Alpine Linux

---

## 📦 Docker Strategy

This project uses a **multi-stage Docker build** to produce a small, secure, and production-ready image.

### Build Stage
- Installs dependencies
- Builds the Next.js application
- Uses `node:18-alpine`

### Production Stage
- Copies only required artifacts
- Excludes build tools and source files
- Optimized for runtime performance

---

## 🐳 Dockerfile

The `Dockerfile` is located at the project root and follows Docker best practices such as:
- Multi-stage builds
- Minimal final image
- Easy CI/CD integration

---

## ▶️ Run the Application with Docker

### 🔨 Build the Docker image

```bash
docker build -t web-harmonium . 
```

### ▶️ Run the container:
```bash
    docker run -p 3000:3000 web-harmonium
```
Open your browser and visit:
```bash
    http://localhost:3000
```
Run Without Docker (Optional)
-----------------------------
To run the application locally without Docker:
```bash
    npm install
    npm run dev
```
 📁 Project Structure
-----------------

    .
    ├── Dockerfile
    ├── README.md
    ├── package.json
    ├── package-lock.json
    ├── public/
    ├── pages/
    └── components/

Environment Variables
---------------------
Environment variables can be passed at runtime using Docker:
```bash

    docker run -p 3000:3000 -e NODE_ENV=production web-harmonium
```
📌 Future Enhancements
-------------------
- Distroless production image
- Docker Compose setup
- Kubernetes deployment
- CI/CD pipeline using GitHub Actions
-----------

Contributing
------------
This repository is intended as a Dockerization example.
For application-level changes, please refer to the original repository:
https://github.com/MrAkbari91/web-harmonium

License
-------
This project follows the same license as the original repository.
