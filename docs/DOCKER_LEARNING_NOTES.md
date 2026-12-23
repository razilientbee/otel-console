## 1. What is Docker?
- Docker is a software platform that provides OS level virtualization and containerization.
- Docker is a software platform for building and running applications in containers

## 2. What is a container?
A container is an isolated process that runs applications or parts of it. It includes the files and dependencies that application or its parts require to run consistently without relying on anything installed on the host machine.

## 3. What is a process?
- A process is a program that is currently running.
- Take example of a webserver or database. 
- In Docker, a container is that running process or sometimes a group of processes, which are isolated and have their own filesystems, networks and process view. It shares the host machine's kernel unlike Virtual machines which require separate guest Operating systems.

## 4. Application Dependencies
- A software dependency can be defined as software components that application depend or rely on to excute or function correctly.
- Software dependencies provide capabilities like accessing the database, networking authentication, security etc that enable developers to build and run apllications efficiently.
- A software dependency can be a library, package, module, framework, or service used by an application.
- Software dependencies enable applications to perform specific functions they do not implement themselves.\
[Reference-1](https://www.sonatype.com/resources/articles/what-are-software-dependencies)

- Example: Common dependencies packaged within an app includes its language runtime, libraries and sometimes  OS  files or tools it needs

## 5. Servers and Virtualization
- A server is basically a powerful computing machine that has a good size memory, one or more CPUs, one or more disk drives, one or more network interface cards, GPUs and operating systems.
- Physical servers can be is rack mountable or desktop servers.

#### Basic compute device components
- CPU is involved in all the operations of the computing device and is the central processing unit.
- RAM or main memory is used to hold data when a process is running.
- Hard disks and solida state drives are used for persistent storage
- Network interface cards enable network connections and can be wired or wireless.
- GPUs are specialized units that works with graphics and are used to achieve system processing speedup.

#### Scaling servers
- As the numbers of users increase, the load on the servers increase, and the performance of the servers may degrade.
- Thus, there we need to increase or scale servers to achieve desired performance.
- This scaling of servers is provided as flexible subscription based cloud technology by companies such as Microsoft, Google, Amazon etc.
- Datacenters are usually designed as a monitories, HVAC equipped spaces for hosting large number of servers that faciliates cloud computing.
- Cloud computing can be simply defined as on demand delivery of compute resources as per requirements.

#### Virtualization

- Virtualization is a technology that allows you to create virtual simulated environments from a single, physical machine.
- Virtual machines is a computing environment that functions as an isolated system with its own CPU, operating system (OS), memory, network interface and storage created from a pool of hardware resources.
- VMs are usually single data file ex: ISO file or VMDK file.
- Hypervisors support VM creation and management.
- A hypervisor is software that separates a system's physical resources and devides those resources, such as CPU, memory and storage, so that virtual environments can use them as needed. 
[Reference-2](https://www.vmware.com/topics/server-virtualization)
[Reference-3](https://www.redhat.com/en/topics/virtualization/what-is-virtualization)

#### Types of Hypervisors
- **Type 1**: Referred to as native or bare-metal hypervisor, runs directly on the host's hardware to manage guest OSs. It takes place of a host operating system, and VM resources are scheduled directly to the hardware by the hypervisor.
- **Type 2**: Also known as hosted hypervisor, it runs on top of conventional host operating system and provides abstraction  to guest OS running on top of it. VM resources are scheduled against a host operating system, which is then executed against the hardware.


#### Drawbacks of a VM
- VMs are usuallu heavy weight as they require complete guest OS to run.
- Have limited scalability
- Poor support for development, testing and production.
- Redundant OS overhead, ie require a complete guest OS.
- Inefficient image management (ISO and VMDK)
- Low portability


## 6. VMs vs Containers
![VM vs Conatiners](images/DC-1.png)

- Virtual machines usually require a full guest OS with its own kernel system, system services and virtual hardware on top of the hypervisor.
- Although it provides good isolation, each VM takes gigabytes of disk and RAM and takes time to boot.
- Docker uses containers instead of full VMs.
- Containers share host OS rather than booting a separate guest OS for each app.
- Containers contain packages dependencies as each container bundles only the app code, runtime and required libraries, making it lightweight and fast to start and run as compared to VMs.
- Containerization provides isolation without full virtualization.
- Docker isolates a container's processes, filesystem, and network, so apps do not clash, while still running as lightweight processes on the host OS.


#### What is a container?
A container is a lightweight , isolated process running on a shared system kernel, packaged with everything it requires to run, including code, libraries, environment variables, runtime and configuration files.\

A container may contain
- Code
- Runtime
- Configuration
- Dependencies 


Applications can be run inside the container.

A container is a standard unit of software that packages up code and all its dependencies so that the application can run quickly and reliably from one computing environment to another.\
[Reference-4](https://www.docker.com/resources/what-container/)

#### Features of containers
- Does not need a separate operating system, hence lightweight.
- Isolated, self contained environment
- Faster to create and tear down, thus supporting faster scaling.
- Repeatable
- Reproducible
- Portable
- Scalable
- Provides efficient image management

To build, ship and run containers, we need a container runtime engine be installed on the host operating system.

- Containers share the host OS kernel through container engine.
- A Container engine facilitates the creation and management of images and containes. If we are specifically considering Docker, it is called a Docker engine.
- Docker is the most popular container engine currently.
- Docker offers a free Community Edition (CE) and paid Enterprise Edition (EE) of its proprietary software.\

Note: Containers can be run within virtual machines as well by installing container engine within VM.\


**Popular container engines & runtimes are**
- Docker
- Linux containers - LXC (system level containerization framework)
- Containerd - geared towards Kubernetes deployment
- CRI-O: geared towards Kubernetes deployments.



##  7. Docker Architecture
![Docker Architecture](images/DC-2.png)


- Docker is a software platform that simplifies the process of building, running, managing and distributing applications using containers.
- Developed by Docker Inc [Reference-5](https://www.docker.com/)
- Docker is open source
- Docker virtualizes the host operating system (ie containers use the same kernel)
- Applications run as isolated environment within container.

#### Various Components of Docker

Docker uses a client-server architecture at its core and has the following components
1. Docker daemon
2. Docker client
3. Docker registry\
[Reference-6](https://kodekloud.com/blog/docker-architecture/)

**1. Docker Daemon**
- It is also known as dockerd.
- It is the actual process that runs the containers
- It runs as a background process and manages container lifecycle.
- The Docker daemon has a REST API (called the Docker Engine API), which is a way for other programs to talk to it and give it commands.
- It listens to Docker APU requests (from the Docker client) and manages containers, images, networks and volumes.
- Whenever "docker" command is used, the client uses the API to tell Docker daemon what it should do.
- It builds container images requested by client
- It interfaces with the docker registries to pull or publish images as rrequested by the client.


**2. Docker Client**
- A primary way to interact with Docker.
- It is a commandline utility that allows users to interact with Docker daemon.
- The Docker client communicates with the Docker daemon via the REST API.
- A REST API follows the design principles of the REST architectural style. [Reference-7](https://www.redhat.com/en/topics/api/what-is-a-rest-api)
- Docker client can run on the same host as Docker daemon, or it can run on a separate machine and communicates with Docker daemon over the network.


**3. Docker Registry**
- Docker registry is a central storage location for distributing Docker images.
- Docker Hub is a most common type of registry used.
- Developers can upload or publish images in Docker Hub for others to use.
- BY default, Docker is configured to look for images in Docker Hub.
- Commands like docker pull or docker run, automatically retrieves the necessary images from the registry configured.


#### Important Docker Concepts

**Docker Images**
- Images are read only binary templates used to build containers.
- They contain application code, libraries, dependencies required to run the application.

**Docker Host**
- Ther server, computer or virtual machine where the Docker engine is installed.

**Docker Containers**
- They are encpsulated environments in which you can run the applications.
- A container is an instance of Docker image.
- It packages the application and its dependencies into a single executable unit.


## 8. Lab Setup

Install the Docker on Ubuntu VM using the following guided steps

[Docker installation and setup Guide](https://docs.docker.com/engine/install/ubuntu/)


#### Objectives
1. To use Docker for local deployment, and later use the same setup to test and validate server-side container deployments.
2. To learn to use Docker in the local setup.
3. Design and develop a simple multi container web app and test and validate its working and deployment.


#### Active runtime parts 

1. **Docker client (docker CLI)**: The command-line tool where you type commands like docker run or docker build. It does not build or run containers itself, it translates the command into a request and sends it over a local Unix socket (or network) to the daemon.

2. **Docker REST API:** The communication interface between the Docker Client and Docker Daemon.

3. **Docker Daemon (dockerd)**: The background service running on your Ubuntu VM (Docker Host). It listens for API requests and coordinates everything: pulling images, building layers, setting up networks and managing storage.

4. **containerd**: A lower-level daemon beneath dockerd that handles images transfers, local image storage on disk and supervising container lifecycles

5. **runc:** The low-level container runtime that containerd calls to actually create a container. It configures Linux kernel isolation, starts the app process and then exits.

6. **Docker Registry:** A central library for storing and sharing images (Docker Hun by default, or Amazon ECR when you move to AWS)


#### Docker Objects

1. **Dockerfile:** A plain text recipe file containing step-by-step instructions to build an image.

2. **Docker Image**: A read-only, layered template built from a Dockerfile containing the app code, runtime and dependencies

3. **Docker Container:** A running or stopped instance of an image, with its own isolated process space, network interface and thin writable filesystem layer on top

4. **Docker Volumes:** Persistent storage managed outside a container's lifecycle so data (like database files or uploads) survives when a container is stopped or deleted.

5. **Docker networks:** Virtual networks that allow containers to safely communicate with each other and with the external machines or network.


## 9. Otel-console Setup

**otel-console** is a sample web app consisting of 3 tier architecture - front end, backend and the database.

The current status of this project is depicted in the screenshot below.


![otel-console status](images/DC-3.png)

- It is a containerized IoT open telemetery sesnsor grouping console to manage sensor group collection.
- This project is currently being version controlled on Git.
- The application is being developed to understand and learn how Docker can be used for application isolation,containerization, wiring and working of multi container setup and data persistence.

Documenting the current web app setup modulewise.

#### 1. Database

![Database](images/DC-4.png)

- The database provides a persistent, structured state that survives container restarts.
- In this project, the database stores information about sensor groups and telemetry readings
- In our set up having a separate database container decouples storage from compute.
- We are particularly using PostgreSQL, which is an open-source relational database managment system.
- It is the actual database server software that stores, organizes and manages the application's data using SQL.
- In otel-console webapp, PostgreSQL is run in it's own dedicated container directly from the offcial postgres:16-alpine image
- postgres:16-alpine image starts out completely blank, that is the postgresql engine is installed, but zero tables and no application data.
- init.sql is the database schema which acts as the blueprint telling PostgreSQL which tables to build, (ie ex groups and telemetry).

**How the init.sql initializes the postgresql container if the original postgre:16-alpine is immutable?**
- postgre:16-alpine is completely immutable.
- But it can be initialized during container start up through a pre-built hook inside the image.
- The developers of postgres have baked a stratup script within the image that is capable of detecting and accepting initialization scripts.
- /usr/local/bin/docker-entrypoint.sh is the startup script within the postgre-16-alpine image
- The script is programmed to look inside a specific empty folder /docker-entrypoint-initdb.d/, every time the container boots.

#### 2. Backend

![Database](images/DC-5.png)

- In otel-console, the backend is the middle layer which sits between the web UI and the database.
- otel-console uses a combination of Node.js + Express for its backend
- A broswer should not be able to directly access the database, doing so would result in a security risk, exposing sensitive database credentials.
- To handle this, the backend supports the following
	- Protects the database by holding the database credentials privately via container environment variables
	- It receives JSON/HTTP requests from Nginx, runs parametrized SQL queries against PostgreSQL on a specific port, ie 5432 and returns clean JSON  responses.
	- Stays stateless and does not store any data inside the container itself. THis helps to restart, rebuild or scale backend containers without losing data.
	
**Understanding server.js**
![Database](images/DC-6.png)

- server.js is application logic layer and is the middleman between the webpage and the database.
- The script is written in javascript and Node.js is the engine that executes it outside web browser.
- Express is the web server framework running inside server.js. It handles listening on a port 3000, matching incoming URLs and sending back JSON responses.
- The ports defined are fallback patterns, they can be changed.
- In the current implementation of server.js, the following HTTP API endpoints are exposed:
	- GET /api/health: queries to confirm the database is reachable or not.
	- GET /api/groups: Fetches all sensor group configurations from sensor_groups.
	- GET /api/telemetry: Fetches the most recent 50 readings from telemetry_logs.
	
**What exactly is Node.js?**
- Node.js is a runtime environment that executes JavaScript directly on the Linux container, giving it access to OS environment variables (process.env), network ports (3000) and database connections outside the web browser.

**What is a runtime?**
- A runtime is a software engine that takes y=the plaintext code and actually executes it on the computer's operating system.
- Example, Node.js is a runtime. When the container starts, Node.js reads server.js, translates the JavaScript into machine instructions and connects the code to container's memory, CPU and network interfaces.

**What are environment variables?**

[Reference-8](https://kodekloud.com/blog/docker-architecture/)

- Environmental variables are named values, stored outside the code, that tells an application how to behave in its current environment.
- Environment variables sits outside the application code.
- They simplify configuring apps.
- They help manage secrets and credentials and keep the settings consistent across envrionments.

**What is process.env?**
- In Node.js, the current running programs is represented using a built-in object called process.
- .env is the look dictionary that is attached to it.
- During startup, process.env tells the backend or server.js in our case, which DB_HOST it must connect to.


**Understanding backend/package.json**
- package.json acts as a blueprint or manifest  for Node.js (in currnet implementation) application.
- It lets the Node.js and Docker know, what external libraries the backend needs and how to start the server.

![Database](images/DC-7.png)

- express is the web server framework that handles the HTTP routes /api/health, /api/groups, api/telemetry.
- pg is the PostgreSQL driver that lets Node.js connects to the database and run SQL queries.
- cors (cross-origin resource sharing) is a HTTP-header based mechanism that allows a server to indicate any origins (domains, ports etc) other than its own from which a browser should permit loading resources.
 [Reference-9](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/CORS)
 
 
 So the backend is a REST API built with **Node.js** and **Express** packaged into a custom Docker image ('otel-console-backend:v1') listening to an internal port '3000'. 
 
**Why it can be addressed as a REST API?**
- The application logic is written in Javascript.
- It is being executed by Node.js runtime.
- It supports HTTP verbs abd resource URLs i.e, pairs standard HTTP actions (app.get...) with clear data nouns (/api/groups for sensor groups, /api/telemetry for readings)
- Supports clean JSON data responses.
- Stateless excution i.e, it does not retain anything between requests.
- Uses standard HTTP status code. 

 
#### 3. Frontend
 

 ![Database](images/DC-8.png)
 
 - fronted is the public facing entry point into the otel-console app.
 - For this sample web, the frontend comprises of Nginx and an index.html page.
 - Nginx acts both as a static web server and acts as a reverse proxy.
 
 **What is Nginx?**
 nginx ("engine x") is an HTTP web server, reverse proxy, content cache, load balancer, TCP/UDP proxy server, and mail proxy server. [Reference-10](https://nginx.org/en/)
 
 -In otel-console implementation, Nginx acts as a static server which delivers index.html directly to the browser so you can view the dashboard.
 -Also acts as a reverse proxy, i.e, intercepts any browser request starting with /api/ and forwards it privately over Docker's internal bridge network.
 
  ![Database](images/DC-9.png)
  
  The image depicts the contents of files present in the front end ie, Dockerfile  index.html  nginx.conf

 - nginx conf is a plaintext file that tells Nginx hiw to work or behave once it is packaged inside the container.
 - For otel-console, Nginx web server image is officially pulled (nginx:alpine) from the registry.
 -Alpine Linux is a stripped-down Linux distribution that keeps the entire container image low around 45 MB.
 - Here, we require a custom container packaging Nginx and our custom index page, so we use a layering technique Supported by Docker.
 - Docker images work like a stacked, read-only layers, each instruction in the Dockerfile adds a new layer directly on top of the base image pulled from the Docker Hub.
 
   ![Database](images/DC-10.png)
 [Reference-10](https://docs.docker.com/engine/storage/drivers/)
 
 In otel-console frontend, the stack is built from bottom to top
 - Base layer pulls the official Nginx web server and alpine linux file systems from DockerHub
 - It is then stacked with reverse-proxy routing rules on top of the default Nginx configuration
 - In the application layer, dashboard (HTML/Javascript) is stacked into Nginx's web root directory (/usr/share/nginx/html).
 - Individual layers are immutable.
 - Once built into a Docker image, all layers merge into one uunified, read-only filesystem.
 

#### Creating Docker Images

**Frontend image**

- The command "docker build" is used for creating specified images
- Frontend image was created using the following command
	**docker build -t otel-console-frontend:v1 ./frontend**

- Dockerfile saved within the frontend  specifies what to include in the image
- **docker build** reads the Docker file **frontend/Dockerfile** and stacks the layers (nginx.conf and index.html) on top of nginx:alpine
- -t otel-console-frontend:v1, names and tags (t) the resulting docker image so that it can be referenced clearly
- ./frontend is the build context, ie the frontend in the current implementation.


**Backend image**

- **docker build -t otel-console-backend:v1 ./backend**
- The above command build the otel'console's backend image
- -t specifies and names the image created, in this case, the image is named as **otel-console-backend:v1**
- It reads the backend specified Docker file, **backend/Dockerfile**, installs the dependencies specified, like package.JSON, copies the server.js and combines them into a local image **otel-console-backend:v1**


**Database image**

- **docker pull postgres:16-alpine**
- the postgre alpine is directly pulled from the Docker Hub
- ./db/init.sql is applied at the container startup via bind mount, rather than baking into a custom database image.

   ![Image](images/DC-11.png)
   
 - The above image shows all the current Docker images either created locally or pulled from Docker Hub.
 
#### Orchestration

 [Reference-11](https://docs.docker.com/compose/)
 
- Docker compose is a tool for defining and running multi-container applications.
- It streamlines application development and deployment experience.
- It simplifies managing services, networks, and volumes in a single YAML file. 

 ![Image](images/DC-12.png)
 
- The above shows the configured yaml file for otel-console web-app
- Each item specified under the services is the runtime configuration blueprint for one container in the application that Docker compose needs to launch, network and manage.
- Docker compose is a tool for defining and running multi-container applications.
- Compose simplifies the control of the entire stack, making it easy to manage services, networks and volumes in a single YAML configuration file.
- With a single command, all the services can be created and run from this configuration file.
- Service in docker-compose.yml results in a running container. It defines how Docker should instantiate and wire that image at runtime, with environment variables to inject and which volumes to mount, which ports to open etc.


**Why Docker calls it a service instead of containers?**
- The name given to a service directly becomes its network address and is used as internal DNS hostname within the Docker's private virtual network
- Locally, each service instantiates a single container, but when the scenario is moved to a cloud environment, like AWS ECS, that same "service" concept lets multiple container run behind the load balancer.


**Environment variables**
- The environment block under each service in the YAML file defines the environment variables that the Docker injects into that specific container when it starts.
- db gets PostgreSQL's bootstrap variables so the database engine initializes on first boot.
- backend gets the connection settings, server.js reads via process.env
- frontend does not require environment block in the current implementation
- the block environment: sets the variable when the container starts and not when the docker builds.

**Docker volumes and bind mount**

 ![Image](images/DC-13.png)
 
 The above image shows the current volumes defined in the YAML file.
 
 **What are volumes?**
 
  [Reference-12](https://docs.docker.com/engine/storage/volumes/)

 - Volumes are persistent data stores for containers, created and managed by Docker.
 - Explicitly volumes can be created using the following command: **docker volume create**
 - It is a storage area managed outside the container's writable filesystem layer.
 - It can be visualized as as external hard drive, which can be plugged into the container and its data lives independently of the container's lifecycle.
 - A volume keeps the database intact across container restarts.
 
 **What volume is currently defined in otel-console**
 
 - The volume created is named as pgdata.
 - It is declared in the volumes: block in the YAML file.
 - It is attached to the db (postgres:16-alpine) service.
 
 **What does it store?**
 
 - It stores PostgreSQL's data directory (typically mounted at /var/lib/postgresql/data inside the container):
 	- System catalog files and cluster metadat
 	- sesor_groups and telemetry_logs tables, indexes, and WAL (write ahead log) files.
 	- Any inserted after the initial db/init.sql seed
 	
 **Where is it stored on the host?**
 
 - On a standard Linux Docker Enginer host (like the current VM), Docker places named volume under **/var/lib/docker/volumes/pgdata/_data**
 - These can be inspected using **docker volume inspect pgdata**.
 
 
 **What is bind mount?**
 
   [Reference-13](https://docs.docker.com/engine/storage/bind-mounts/)
   
   - When you use a bind mount, a file or directory on the host machine is mounted from the host into the container.
 - It links a specific file or folder directly from the host machine into the container path.
 - Instead of Docker creating and managing a hidden storage area, both sides point to the exact same host file, so the changes made on the host are immediatly visible inside the container.
 

**How it is used in otel-console**?

- In the current stack, the bind mount is ./db/init.sql mapped into the db container's initialization directory, typically /docker-entrypoint-initdb.d/init.sql
- When the PostgreSQL starts against a fresh, empty data directory, it automatically runs scripts in **/docker/entrypoint-initdb.d/** to create the app's tables ex sensor_groups, telemetry_logs and seed initial rows.
- init.sql only runs on first initialization of an empty database directory. If ./db/init.sql is edited later and pgdata already has data, PostgreSQL won't re-run it automatically unless the volume is reset.


## 10. Launching Otel-console
 
 - Once the images and docker-compose.yml are ready, launching and testing proves the three tiers actually work together.
 - This is to check if the database initializes correctly, the reverse proxy (nginx) routes /api/ calls to Express (in backend), the UI loads on host port 8080 and data survives a restart.
 - To instantiate and launch the designed multi-container web app, otel-console, run the following command **docker compose up -d** from ~/docker-lab/otel-console, where docker-compose.yml is stored.
- docker compose reads the docker-compose.yml, creates the project's bridge network.
- It then attaches pgdata and ./db/init.sql and wires the db, backend and frontend together.
- **up**, creates and starts any missing containers
- **-d** runs the stack in the background.

 ![Image](images/DC-14.png)
- Image shows that all the 3 containers have been instantiated and composed

![Image](images/DC-15.png)
- The above image shows the output of the command **docker compose ps**
- It is used to check the status and port mapping.
- **docker compose ps** lists the containers managed by docker-compose.yml project.
- It displays their current runtime snapshot.
- It filters to the containers defined in the current Compose project.

![Image](images/DC-16.png)
- The screenshot displays the compose logs viewed using the command **docker compose logs -f**.
- Logs prove beneficial in tracking container exits and failures.


## 11. Testing the otel-console V1

#### Container & port check
- First confirm if all three services are up and running.
- Check if only the front end publishes 8080:80
- Use the following command **docker compose ps**

![Image](images/DC-17.png)

Container and port check using docker ps.

#### Database Check

- Verify if PostgreSQL is accepting queries and if init.sql has populated the schema or not.
- run **docker compose exec -T db psql -U otel_user -d otel_console -c "\d+"** and  **docker compose exec -T db psql -U otel_user -d otel_console -c "\dt" -c "SELECT count(*) AS groups FROM sensor_groups;"**
- Both commands run a read-only check to verify the db container to see what the PostgreSQL created from init.sql
- **docker compose exec -T db** runs a command inside the running db container.
- **psql -U otel_user -d otel_console** connects to PostgreSQL as otel_user inside the otel_console database.
- **-c "\d+"** Lists every object in the database (tables, ID sequences, indexes) along with extra details owner, persistence and size.
 
 
 ![Image](images/DC-18.png)
 
 - Because 'docker-compose.yml' configures **POSTGRES_USER: otel_user** and **POSTGRES_DB: otel_console** with default user added, run the psql checks as **otel_user** 
 
 
#### End to End check using curl

- The following commands tests the backend API through Nginx proxy server
	- curl -fsS http://localhost:8080/api/health && echo
	- curl -fsS http://localhost:8080/api/groups && echo
	
	![Image](images/DC-19.png)

- curl checks proves that browser/client from frontend(Nginx 8080) can connect to the backend(Express /api/*) which connects to the db (PostgreSQL otel-console).
- The output responses confirm the full API-to-database path is working cleanly through the Nginx reverse proxy server.


- **{"status":"ok","dbTime":"2026-12-19T11:42:57.590Z"}** confirms that Nginx port 8080 forwarded /api/health to the backend container over internal Compose DNS.
- Express handled the request and returned 200 (success)
- dbTime proves the backend actually  executed a query against PostgreSQL (db) and got a current timestamp back.

- **[{"id":1,"name":"hvac-floor-1","collection_mode":"active"},{"id":2,"name":"cleanroom-a","collection_mode":"off"}]**
- From the output it could be observed that, backend authenticated to otel-console as otel-user (matching DB_USER / POSTGRES_USER) and queried the sensor groups.
- The JSON arrays matches the 2 rows verified earlier in pssql, with expected coumns (id, name, collection_mode).

#### End to End check via browser
Let's now check through the browser. There are are 3 links specified in the server.js
1. /api/health
2. /api/groups
3. /api/telemetry

1. Health: http://localhost:8080/api/health
![Image](images/DC-20.png)

The browser returns 200 OK with JSON containing "status":"ok" and a current dbTime timestamp.


2. Groups: http://localhost:8080/api/groups
![Image](images/DC-21.png)

The browser returns with the JSON array of seeded sensor groups (hvac-floor-1, cleanroom-a)


3. Telemetry: http://localhost:8080/api/telemetry
![Image](images/DC-22.png)

The browser returns nothing as telemetry logs is currently empty.

This completes otel-console V1.


## 11. Otel-console v2

#### v1 testing and confirmation

First, let's start with testing the existing setup.

 - **docker compose down && docker compose up -d**

 - **docker compose ps**

 - **curl -fsS http://localhost:8080/api/health && echo**
 
 
![Image](images/DC-23.png)

- docker compose down stops all the services, in this case, it stops frontend, backend and db.
- It deletes the container instances themselves along with any temporary, unwritten data associated with them.
- Remove the compose bridge network.
- Removes any named volumes like pgdata unless --volumes is passed
- **docker compose up -d** recreates the Compose network
- Instantiates brand new containers from the existing local images.
- Re-attaches the existing pgdata volume, so that the PostgreSQL rows survive even though the db container itself new.
- **docker compose ps** confirms if the instances are running and healthy.
- **curl -fsS http://localhost:8080/api/health checks if the db data is accessible or not.


**What is a bridge network?**
- By deafult, Compose sets up a single network for the created app.
- Each container of each serves joins this default network and is reachable by other containers on that network and is discoverable by its service name.
- This network uses the bridge driver.
- when **docker compose up** is run, Compose creates a network named <project-name>_default and attaches all services to it.
-Each service registers its name with an internal DNS server, so containers can reach each other using the service name directly.
[Reference-14](https://docs.docker.com/compose/how-tos/networking/)

#### Otel-console frontend update

- The frontend of otel-console is updated by integrating a tailwind CSS template which provides a clean dashboard UI to the console.
- It also includes an explicit "Fetch from DB" call to action that pulls live data from the database.
- Update the index.html code and run the following command:
- **docker compose up -d --build frontend**

![Image](images/DC-24.png)

- docker compose up reconciles the desired state defined in docker-compose.yml creating missing networks or volumes and starting or recreating the containers as required.
- -d runs this process in the detached mode in the background
- --build option builds the image for taget service before starting them
- frontend scopes the command to only the frontend service.
- This command does not create duplicate commands, if already the service mentioned in the command is instantiated and running.
- This due to Compose managing the containers using project + service identity which is deterministic naming and hence it keeps a single active frontend instance per project.

- To verify if the changes are reflected, verify the UI via the browser by typing http://localhost:8080/

![Image](images/DC-26.png)

The above image shows how otel-console UI is rendered on the browser.


#### Otel-console db update

- Added a seed-v2.sql script which adds dummy data into the existing PostgreSQL tables: sensor_groups and telemetry_logs without wiping pgdata or recreating the database volume.
- init.sql is not re-executed.
- Because, init.sql only ran during first time db initialization when the data directory, pgdata was empty. Once it ran, v1 schema and initial rows already persists inside the  pgdata volume or the directory.
- The seed-v2.sql script is run on top of the existing database state. The original tables and rows created by init.sql stays in place alongside the newly added rows.
- If in case pgdata is wiped out, init.sql would run first on empty init and seed-v2.sql would still need to be applied separately.
- Also, PostgreSQL does not require to run --build or mount beacuse, there is no custom Dockerfile or image build and the db uses a service that uses an upstream image- postgres:16-alpine.
- The command **docker compose exec -T db psql -U otel_user -d otel_console < db/seed-v2.sql** feeds the seed-v2.sql file over stdin into the psql client inside the already-running db container.

Once you update the the pgdata viw seed-v2.sql script, verify the table schemas using the following command
- **docker compose exec -T db psql -U otel_user -d otel_console -c "\d sensor_groups" -c "\d telemetry_logs"**
- The image below shows the output of the same.

![Image](images/DC-27.png)

- Once the database has been updated, update the index.html to match the updated schema.
- Next, rebuild and verify using **docker compose up -d --build frontend**
- Verify through the browser if the console fetches the data and displays it correctly using the address  http://localhost:8080/.
- The images below shows the updated dashboard which fetches and reflects the data stored in the database.

![Image](images/DC-28.png)
![Image](images/DC-29.png)


#### Understanding what happens when db container is stopped and then started.
 
 **Stopping the db container (stop or down)**
 
 - PostgreSQL receives a shutdown signal, it flushes dirty buffers to disk, closes active client connections, writes a clean checkpoint, and exits.
 - A clean checkpoint means PostgreSQL flushes modified data pages from memory to the actual table/index data files on to the disk that is the PostgreSQL writes modified pages into its data files (like base/...) inside the PGDATA directory—which in the current setup is backed by the pgdata volume.
 - Uncommitted transactions are discarded.
 - The pgdata volume stays intact with the otel-console database, sensor_groups and telemetry_logs rows.
 - Requests to /api/health, /api/groups and /api/telemetry fail when db is down.
 - WAL or write ahead logs can be viewed as a journal of changes and it is saved in mounted volume, pgdata.
 
 
 **Starting the db container (start or up)**
 
 - PostgreSQL mounts pgdata, checks the file/WAL for crash recovery and opens an existing cluster.
 - init.sql does not run again because pgdata is already initialized.
 - v1 + seed-v2.sql data becomes queryable again.

This completes intended otel-console v2 changes.



## 12. Understanding how to deploy containers in AWS

#### Container Registry vs container runtime on the cloud

- While deploying a containerized app onto the cloud, it is necessary to understand the separation between where images are stored and where the containers run.

**Registry**
- Amazon ECR - [Reference-15](https://docs.aws.amazon.com/AmazonECR/latest/userguide/what-is-ecr.html)
- Amazon Elastic Container Registry (Amazon ECR) is an AWS managed container image registry service that is secure, scalable, and reliable. 
- Amazon ECR supports private repositories with resource-based permissions using AWS IAM. This is so that specified users or Amazon EC2 instances can access your container repositories and images. 
- You can use your preferred CLI to push, pull, and manage Docker images, Open Container Initiative (OCI) images, and OCI compatible artifacts.
- Amazon ECR Lifecycle policies help with managing the lifecycle of the images in your repositories.
- Image scanning helps in identifying software vulnerabilities in your container images.
- Cross-Region and cross-account replication makes it easier for you to have your images where you need them.
- Pull through cache rules provide a way to cache repositories in an upstream registry in your private Amazon ECR registry.

**Compute Host**
- A compute host is a virtual machine that runs the Docker daemon and executes the containers.
- Amazon EC2 - [Reference-16](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)
- Amazon Elastic Compute Cloud (Amazon EC2) provides on-demand, scalable computing capacity in the Amazon Web Services (AWS) cloud.
- Amazon EC2 instance is essentially a virtual machine running inside the AWS infrastructure. [Reference-17](https://builder.aws.com/content/3JvN9sTRAG2I8HnuqrfPGGriQ2G/amazon-ec2-explained-your-first-virtual-server-on-aws)
- Using Amazon EC2 reduces hardware costs so you can develop and deploy applications faster.
- You can use Amazon EC2 to launch as many or as few virtual servers as you need, configure security and networking, and manage storage. 
- You can add capacity (scale up) to handle compute-heavy tasks, such as monthly or yearly processes, or spikes in website traffic. 
- When usage decreases, you can reduce capacity (scale down) again.

**Amazon EC2 features**

- **Instances:** Virtual servers.
- **Amazon Machine Images (AMIs):** Preconfigured templates for your instances that package the components you need for your server (including the operating system and additional software).
- **Instance types:** Various configurations of CPU, memory, storage, networking capacity, and graphics hardware for your instances.
- **Amazon EBS volumes:** Persistent storage volumes for your data using Amazon Elastic Block Store (Amazon EBS).
- **Instance store volumes:** Storage volumes for temporary data that is deleted when you stop, hibernate, or terminate your instance.
- **Key pairs:** Secure login information for your instances. AWS stores the public key and you store the private key in a secure place.
- **Security groups:** A virtual firewall that allows you to specify the protocols, ports, and source IP ranges that can reach your instances, and the destination IP ranges to which your instances can connect.


## 12. VPC and networking

- AWS VPC Basics
[Reference-18](https://www.youtube.com/watch?v=43tIX7901Gs)

**What is VPC?**
[Reference-19](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html)

- Amazon VPC (Virtual Private Cloud) is a logically isolated virtual network in AW where resources like EC2 and databases can be launched and controlled with defined IP ranges, subnets, routing and security rules.
- Subnets are smaller slices or parts of VPC that live in a single availability zone, commonly split into public subnets (for internet-facing resources) and private subnets (for internal services and databases)
- Route tables are used to define rules that decide where the network traffic goes inside the VPC , between subnets or out to gateways.
- Gateways allow the resources in public subnets talk directly to the internet (one per VPC).
- NAT gateway lets private subnet resources initiate outbound internet access while blocking unsolicited inbound traffic.

**Amazon VPC**
![Image](images/DC-30.png)

- AWS  resources can be launched in isolated virtual networks defined in the Amazon VPC.
- This virtual network closely resembles a traditional network that one would operate in a data center, along with benefits of using the scalable infrastructure of AWS.
- The above image shows an example VPC with one VPC subnet for each of the availability zones.

**Understanding how networking is used in AWS**

- At its core, an EC2 instance is a virtual machine which is an isolated guest OS running on top of AWS hypervisor hardware.
- Multiple containers can be run within a single EC2 instance as well they could also be spread across multiple EC2 instances.
- When running multiple containers within a single EC2 instance, it should be noted that all of them share the same host's kernel, CPU, RAM and disk bandwidth. So if there is a noisy container, it can starve neighbors unless resource limits have been specified.
- That is why for scaling and tolerance, multiple containers are often deployed across multiple EC2 instances.
- Example, two EC2 instances in different Availability Zones (AZs) each running frontend + backend, while PostgreSQL lives on a dedicated DB host or Amazon RDS.
- In production, and orchestrator could be used to manage distributed EC2 instances.

**Networking between different EC2 instances**

- Managed by the VPC , route tables and security groups
- Each EC2 instance has a network card (ENI) with a private IP inside a VPC (in public or private subnets)
- Route tables decide where packets go (same VPC, anothe AZ, Internet Gateway, or NAT Gateway)
- Security Groups act as stateful firewalls around each instance.


**Networking between containers inside the same EC2**

- Managed by the container runtime (Docker) on that VM
- Docker creates virtual bridges/namespaces inside the OS , so containers talk by sevice name over internal IPs
- AWS SEcurity Groups do not see this traffic unless a container publishes a port to EC2 host.


**Networking between containers across distributed EC2 instances**

- Managed by an orchestrator, overlay/CNI network, or VPC-level task networking.
- When containers run different EC2 instances, a single VMs internal Docker bridge isn't enough anymore.
- Say if containers on server A needs to find a way to find and reach containers on server B. 

**Acronyms**

1. EC2: Elastic Compute Cloud (AWS virtual machines)
2. VPC: Virtual Private Cloud (your isolated virtual network in AWS)
3. IP: Internet Protocol (network address assigned to a machine or container)
4. ECS: Elastic Container Service (AWS's built-in container orchestrator)
5. awsvpc: AWS VPC networking mode (a specific ECS  network setting)
6. ENI: Elastic Network Interface (a virtual network card attached to an AWS resource)
7. EKS: Elastic Kubernetes Service (AWS's managed Kubernetes service)
8. CNI: Container Network Interface ( a plugin standard that wires up container networking)
9. VXLAN: Virtual Extensible Local Area Network ( a protocol that wraps network packets inside other packets to create a virtual network across machines)


**Three aproaches in which multi-host container networking works**

**1. ECS awsvpc (each container group gets its own real AWS network card)**

- Instead of hiding containers behind the EC2's instance's single IP address, AWS attaches a dedicated virtual network card (ENI) directly to each ECS task (a group of 1+ containers)
- Every task gets its own real VPC IP address, just like a mini EC2 instance. That means standard AWS Security Groups and VPC routing control container-to-container traffic directly without requiring any extra virtual network layer.

**2. Kubernetes/EKS with a CNI plugin**
[Reference-20](https://kubernetes.io/docs/concepts/overview/)

-  Kubernetes is an open-source container orchestration system that automates deploying, scaling and managing containerized applications across clusters of machines.
- Docker packages and runs individual containers, while Kubernetes manages and scales many containers across multiple servers.
- In Kuberetes, containers run inside Pods.
- When a Pod starts on an EC2 woker node, a networking plugin (CNI) automatically assigns it an IP address and sets up the routing rules so Pods on different EC2 instances can talk directly without port-mapping collisions.
- On AWS EKS , the default CNI plugin hands out real VPC IPs to POds, while Kubernetes Network Policies (or SEcurity Groups for Pods) control who is allowed to talk to whom.


**3. Overlay Network / Service Mesh (A virtual network built on top of the EC2 network)**

- Tools like Docker Swarm, Cilium, or a service mesh (like Istio/Linkerd) wrap container packets inside regular EC2-to-EC2 packets (using tunneling protocols like VXLAN) so all containers feel like they are plugged into one giant virtual switch across every server. 

- Because container IPs change constantly when containers restart or scale, these setups rely on built-in service discovery (internal DNS) or load balancers so frontend always finds backend by name rather than a hardcoded IP.



## 13. EC2 and container networking in depth.

**Container Addressing**

- When a single container is instantiated on a VM  like in Docker or EC2, the container gets access to two IPs: a private container IP assigned by the container runtime inside the VM, and the VMs own VPC/public IPs assigned by AWS outside it.
- The private IP assigned to the container is given by the container runtime/network daemon (Docker's IPAM - IP Address Management)
- This IP address is only meaningful within the VM.
- VMs AWS IPs are assigned by AWS/VPC/ DHCP when the EC2 instance's ENI (Elastic Network Interface) is created.

**What is Docker bridge network?**

- A Docker bridge network is a private, virtual network that Docker creates inside a single host machine (like one EC2 instance or a VM) so containers attached to it can talk to each other.
- It is a default method by which containers connect on a single machine.

[Reference-21](https://docs.docker.com/engine/network/drivers/bridge/)

- Each container connected to the bridge network has a network interface with addresses in the network's subnet.
![Image](images/DC-31.png)
[Reference-22](https://adex.ltd/docker-bridge-networking-setup-connection-and-troubleshooting)

**Container Networking**
[Reference-23](https://docs.docker.com/engine/network/)

- Container networking refers to the ability for containers to connect to and communicate with each other and with non-docker network services.
- Containers have networking enabled by default, and they can make outgoing connections.
- A container only sees the network interface it's attached to with an IP address, a gateway, a routing table, DNS services and other networking details.
- When Docker Engine on Linux starts for the first time, it has a single built-in network called the **"default bfridge"** network.
- Containers attached  to the default bridge have access to network services outside the Docker host.
- They use "masquerading" which means, if the Docker host has Internet access, no additional configuration is needed for the container to have Internet access.

- Example: Here is a command that instantiates a temporary container, sends one network check to docker.com, and then deletes the container as soon as it finishes.
- This proves the outbound connectivity works from inside the container, through the docker bridge network, to the host VM and eventually the outside network.

![Image](images/DC-32.png)

- busybox is a tiny Linux image used for quick testing/debugging.



**Inspecting Docker Network**

- **docker network ls** lists all Docker networks that currently exist on the machine.
![Image](images/DC-33.png)

- Its observed that there are 4 networks on the VM where otel-console is implemented.
- Among these, three are built-in defaults and one is created automatically by Docker Compose for the otel-console project.
- All the four networks have the scope as local, which indicates that they only exist within this single VM.
- **bridge** is Docker's default virtual switch on this VM. It is created automatically by the Docker daemon when Docker starts. Any random container can join it if a network isn't specified.
- **host** skips container network isolation and uses the VM's network directly.
- **none** disables the networking completely, it only allows loopback (lo) traffic.
- **otel-console_default** is the user-defined bridge created by Compose so that the otel-console containers can talk to each other by sevice name. Only the sevices in that project join it by default, and Docker gives them a built-in DNS so containers can talk by service name like db or frontend.



## 14. Custom Network Creation

#### 1. Create three custom networks

- Create three separate networks
	- edge_net (public/ingress boundary): proxy (Nginx) is the only container that publishes a host port (-p 8080:80).
	- app_net (application tier): frontend and backend can talk to each other by DNS; no host ports published.
	- db_net (data tier): db (PostgreSQL with pgdata) is isolated from edge_net and frontend; no host ports published.
	
- Use the following commands to create these networks.
	- **docker network create edge_net**
	- **docker network create app_net**
	- **docker network create db_net**
	
![Image](images/DC-34.png)
- The above image shows that all three networks have been created and assigned network id successfully.
- Verified using **docker network ls**

- edge_net holds the proxy/entry container which is only container that is allowed to expose a port to the VM or the host.
- app_net holds the frontend and backedn so they can talk to each other while being hidden from direct outside access.
- db_net holds the PostgreSQL and  nothing outside can reach it.
- THis same idea can be translated to AWs, with separate networks resembling VPC subnets, keeping the database off the public internet with private/isolated db subnet.

#### 2. Start db container

- Start the db container first by running the following command.
- docker run -d --name otel-db-lab \
  --network db_net \
  -e POSTGRES_DB=otel_console \
  -e POSTGRES_USER=otel_user \
  -e POSTGRES_PASSWORD=otel_pass \
  -v otel_pgdata_lab:/var/lib/postgresql/data \
  postgres:16-alpine**
  
 ![Image](images/DC-35.png)
 
- **run** creates a new container from an image and starts it.
- **-d** is Detached mode i.e, runs the container in the background and returns your terminal prompt.
- **--name** otel-db-lab — Assigns a friendly name so you can inspect, exec into, or stop it without memorizing a container ID.
- **--network db_net** attaches the container only to db_net (your isolated data tier).
- **-e KEY=VALUE** sets environment variables inside the container:

	- POSTGRES_DB=otel_console — Database created on initial boot.
	- POSTGRES_USER=otel_user — Superuser/application login name.
	- POSTGRES_PASSWORD=otel_pass — Password for that user.

- **-v otel_pgdata_lab:/var/lib/postgresql/data** mounts a named Docker volume (otel_pgdata_lab) to PostgreSQL's data directory so tables and rows survive container recreation.
- **postgres:16-alpine**. the image to run (PostgreSQL 16 on a minimal Alpine Linux base).
	
**Verify the creation**

- **docker inspect otel-db-lab --format '{{range $k, $v := .NetworkSettings.Networks}}{{$k}} ({{.IPAddress}}) {{end}}'**

![Image](images/DC-36.png)

- inspect prints the low level JSON metadata for otel-db-lab.
- --format '...' uses a Go template to print only each attached network name and its assigned container IP address.

#### 3. Start otel-backend on app_net

- Run the following command to create and run the backend container in app-net network.

docker run -d --name otel-backend-lab \
  --network app_net \
  busybox \
  sleep 3600

![Image](images/DC-37.png)

- This creates and starts a lightweight stand-in backend container attached only to app-net (with no connection to db_net), keeping it alive for 1 hour.
- **run**: reates a new container from an image and starts it.
- **-d** runs in detached mode; runs the container in the background and returns your terminal prompt.
- **--name otel-backend-lab** assigns a clear name so you can target it with docker exec and cleanup commands later.
- **--network app_net** attaches the container solely to app_net (the application tier), keeping it separated from db_net.
- **busybox** is a inimal Linux image (~4 MB) that bundles utilities like nc (netcat) and ping.
- **sleep 3600** keeps PID 1 running for 3,600 seconds (1 hour) so the container stays up instead of exiting immediately.

- Verify the isolation using **docker exec otel-backend-lab nc -zw2 otel-db-lab 5432 && echo "REACHABLE" || echo "BLOCKED"**

![Image](images/DC-38.png)

- **exec** runs a command inside the already-running otel-backend-lab container.
- **nc** sepcifies Netcat TCP probe:
- **-z** zero-I/O scan mode (checks if the port accepts connections without sending data).
- **-w2** is 2-second timeout so blocked checks fail quickly.
- **otel-db-lab 5432** is the target hostname and PostgreSQL port.
- **&& echo "REACHABLE" || echo "BLOCKED"** prints REACHABLE on success or BLOCKED on failure.


#### 4. Bridge otel-backend-lab onto db_net

- Test explicitly to the allow side of network segmentation, i.e, connecting otel-backend-lab to db_net without removing it from app_net.
- Run **docker network connect db_net otel-backend-lab**.
- Verify using **docker exec otel-backend-lab nc -zw2 otel-db-lab 5432 && echo "REACHABLE" || echo "BLOCKED"**

![Image](images/DC-39.png)

- Attaches the already-running otel-backend-lab container to a second Docker network (db_net) so it now spans both app_net and db_net acting as a multihomed bridge between tiers.

- **network connect** Subcommand that joins a running or stopped container to an existing network.
- **db_net** Target network to attach.
- **otel-backend-lab** Name of the container being connected.

Verifiability command
- **exec** Runs a command inside otel-backend-lab.
- **nc -zw2** Zero-I/O TCP port scan with a 2-second timeout.
- **otel-db-lab 5432** Target database container and PostgreSQL port.
- **&& echo "REACHABLE" || echo "BLOCKED"** Prints REACHABLE if the TCP handshake succeeds, or BLOCKED if it fails.

- In AWS terms, otel-backend-lab in its app tier while allowing egress/and ingress to DB tier on 5432, similar to updating security Group rule or attaching an interface/route rather than opening the database to the whole VPC or Internet.

- **Note**: Ingress means data or traffic going into a network or system, and egress means data or traffic going out of it

#### 5. Add the edge tier (otel-edge-lab) on edge_net

- Create a lightweight ingress/proxy container on edge_net.

docker run -d --name otel-edge-lab \
  --network edge_net \
  busybox \
  sleep 3600
- **run** creates and starts a container from an image.
- **-d** Detached mode; runs in the background.
- **--name otel-edge-lab** assigns the container name for the edge tier.
- **--network edge_net** attaches it solely to edge_net.
- **busybox** minimal image with nc for reachability checks.
- **sleep 3600** keeps the container alive for 1 hour.

- This starts a stand-in edge/ingress container attached only to edge_net so as to verify if the edge tier cannot jump straight to app_net or db_net.

![Image](images/DC-40.png)

#### 6. Mapping it to AWS Networking

- Docker user-defined bridge networks (edge_net, app_net, db_net) $\approx$ Subnets / network segments separating tiers.
- No shared network between edge_net and db_net $\approx$ No route/interface connecting the public/ingress tier directly to the isolated data tier.
- Explicit docker network connect db_net otel-backend-lab $\approx$ Intentionally allowing traffic across a boundary (analogous to tightening Security Groups and routing only through the app tier).

**Learning checkpoint**
- In the current lab experiment involving creating a custom container networking, three custom networks were created.
- The three isolated bridge networks are edge_net, app_net and db_net.
- They separate the ingress, application and the database tiers.
- These networks were created outside docker compose using "docker network create", so they aren't project-prefixed by Compose.
- otel-db-lab runs postgres:16alpine with no -p host port published and is attached to db_net.
- Instead of custom otel-console backend image, backend stand-in was used.
- After initial verification of connectivity returned "BLOCKED" for app_net, otel-backend-lab was bridged to db_net.
- The term bridging refers to simply attaching one container to a second Docker network while keeping it connected to the first network, in this case the container otel-backend-lab was initially connected to app_net is now being bridged and added to db_net as well.

