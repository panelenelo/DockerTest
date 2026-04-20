# Test repo
Repo for testing some things with docker and compose

## link
https://rob.cogit8.org/posts/optimizing-django-docker-builds-with-astrals-uv/
https://www.reddit.com/r/docker/comments/1f1wqnb/how_i_reduced_docker_image_size_from_588_mb_to/


## Explanation of the Dockerfile
It is a two stage image.
First i declare the working folder.
Then, with compile bytecode, i pre-compile the python.
And with link mode i configure uv to copy files instead
of creating hard links.

With apk add, i am downloading some build dependencies.
With the follwing COPY command, i download the uv binaries
and files for it to work.
The --mount=type=cache is to avoid having to download
dependencies more than once between builds.
The other mounts are to avoid having to copy both files
to the project.
Then with --no-install-project i tell uv not to install
the whole project, only its dependencies, since the project
will be installed later. this is to not have to reinstall
the dependencies every time the code changes, only the
project.
Then i copy the whole project and install it full,
having done that, i can then delete the build dependencies
to ensure a leaner image.

I again start by setting the working directory.
I copy only the project files from the builder image,
and set the flask binary to path, also setting the flask
environment variables the values it needs to work:
	* To identify the app
	* To set where it will run, if not set, the container
	will not be reachable from the host.
