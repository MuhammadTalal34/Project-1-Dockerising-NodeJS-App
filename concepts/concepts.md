1. package.json — Lists what npm packages your app needs (express, dotenv) and how to start it (npm run dev).
2. Dockerfile — The recipe to build the container's internal computer (Linux + Node + node_modules).
3. compose.yaml — The remote control that starts that container, opens port 3000, and links your live code folder.