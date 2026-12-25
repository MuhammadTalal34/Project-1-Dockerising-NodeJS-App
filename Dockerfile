# Lets tell docker what base image we want to use for application
# https://www.minimus.io/post/choosing-the-best-node-js-docker-image

# FROM Picks the base image to build on top of. Every Dockerfile starts with one.

# I am using alpine as its lightweight

## node:24-alpine vs node:24-alpine AS builder
## AS builder  not needed as i will be omitting devDependencies  

# ----------------
FROM node:24-alpine
# ----------------

#WORKDIR: Set the working directory within the container

# ----------------
WORKDIR /app
# ----------------


# Copy package.json and package-lock.json to the working directory
    
# ----------------
COPY package*.json ./
# ----------------


# RUN: Runs a command during the build, such as installing packages. Its results are saved in the image.

# ci = clean install & reads package-lock.json install exact pkg versions & never modifies your lockfile
# --omit=dev =  skip devDependencies (like nodemon, eslint, or test libraries), keeping your final image small.
# ----------------
RUN  npm ci --omit=dev
# ----------------

# 5. COPY . . -> "Take ALL my custom code from my computer and pack it into the container."
# WE NEED THIS because the container doesn't have my app's code yet!
# ----------------
#If your Dockerfile does NOT have USER node: Write COPY . . else 
COPY --chown=node:node . .
# ----------------


#If your Dockerfile has USER node: Always write COPY --chown=node:node . .
# ----------------
USER node
# ----------------

# EXPOSE: Records which port the app listens on. It’s documentation; it doesn’t publish the port.
# ----------------
EXPOSE 3000
# ----------------

# CMD: Sets the default command a container runs when it starts from the image.
# ----------------
CMD ["npm","run","dev"]
# ----------------