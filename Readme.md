## Dockerizing and serving Vue js app

The vuejs-webapp-sample app has been cloned from the git repo : 
https://github.com/ybkuroki/vuejs-webapp-sample

The dockerfile contains dockerbuild context for the application

# Setup : how to use

clone this repo :
```bash
git clone https://github.com/Tupesh/Cloud-tech-Task2
``` 

After cloning change directory to the project
```bash
cd cloud-tech-task2
```

run the docker build command to build the image
```bash 
docker build -t demoapp/vuejs:v1 .
```

(the tag name demoapp/vuejs is replacable as well as the version v1)

then the docker image is build

the dockerfile consists of multistage docker build 

at the first the app's packages are installed and the build is run in node:lts-apline as build-stage

the static files generated are served in the nginx apline image where port 80 is exposed and the nginx server is running with the files
the /usr/share/nginx/html
is the default dir for the nginx server

once the image has been built

run the container 

```bash
docker container run --name container1 -p 8000:80 demoapp/vuejs:v1 
```

# Access the contents: 
➜  Local:   http://localhost:8000/