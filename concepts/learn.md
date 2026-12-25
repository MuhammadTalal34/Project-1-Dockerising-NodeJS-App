# Self Learning Docker 
A Docker build is the process of creating a Docker image from a Dockerfile. The Dockerfile is a script containing a series of instructions that specify the base image, environment setup, application code, and any additional dependencies required by the application. The result of the build process is a Docker image that can be run as a container on any system with Docker installed.
## Creating DockerFile For NodeJS

Its a text document that contains all commands a user can call on cli 
to assemble an image.

### Steps To Follow
Start from a base image that already has your language’s runtime.
Copy in your app and install its dependencies.
Describe how it runs: the port it listens on and the command that starts it.




### Six instructions cover that:
FROM: Specifies the base image to use.
COPY: Copies files from the local filesystem into the Docker image.
RUN: Executes commands within the Docker image.
CMD: Specifies the command to run when the container starts.

###  Layered Architecture of Docker Images

Docker images are built in layers, with each instruction in the Dockerfile adding a new layer to the image. This layered approach allows Docker to cache intermediate layers, speeding up subsequent builds. However, the more layers an image has, the larger it can become, which is why optimizing the Dockerfile is crucial for creating efficient Docker images.

### https://medium.com/@osamamahaar/difference-between-single-stage-and-multi-stage-builds-in-docker-3df6d7e0b277


### Dont Forget 
npm ci requires the lockfile, installs its locked versions, and fails if it disagrees with package.json. --omit=dev is a separate choice that leaves development dependencies out of the image.

