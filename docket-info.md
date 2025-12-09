#### Basic Info
* Restart Docker on host - sudo systemctl restart docker
* local registry running on port 5001
* local registry uses mac credentials (nibeck)
* Docker trusts insecure connnections. edit 

    /etc/docker/daemon.json

        {
            "insecure-registries": ["<MAC_IP>:5001"]
        }
* local registry:
    on Mac - localhost:5001
    on pi. - 192.168.1.214:5001

Start local Registry:  docker run -d -p 5000:5001 --name registry registry:2

#### Per Project (dev host)

Build & Tag for local Registry: 

    docker buildx build --platform linux/arm64 -t localhost:5001/pi-docker-test:latest . --load

Push to Local Registry:

    docker push localhost:5001/pi-docker-test:latest

#### On Remote Host
Pull from docker registry:

    docker pull 192.168.1.214:5001/pi-docker-test:latest
Run the image:

    docker run --rm -it 192.168.1.214:5001/pi-docker-test:latest

Example run script (on pi)

    docker pull <mac-ip>:5001/myapp:latest
    docker stop myapp || true
    docker rm myapp || true
    docker run -d --name myapp --env-file /home/pi/myapp.env -p 8000:8000 myapp:latest


#### Starting the Local Docker Registry

Run the following:

    cd ~/Documents/development/docker-infra
    docker compose -f registry-compose.yml up -d

#### Stopping the Registry

    docker compose down

#### Pushing an image to the registry

    docker tag myapp localhost:5001/myapp:latest
    docker push localhost:5001/myapp:latest

#### Pulling an image from the registry

    docker pull <MAC_IP>:5001/myapp:latest

