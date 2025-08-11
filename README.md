# Packer

## Template sections

- Variables
- Builders
- Provisioners

```json
{
  "builders": [
  ],
  "provisioners": [
  ],
  "post-processors": [
  ]
}
```

## Initialize, format, validate & build

```bash
packer init .
packer fmt .
packer validate .
packer build docker.pkr.hcl
```

## Build image with variable or variable file

```bash
packer build --var docker_image=ubuntu:focal docker.pkr.hcl

# or pass var file name
packer build --var-file=clivars.pkrvars.hcl docker.pkr.hcl
```

## Templates

## Docker

Docker-centric post-processors:

- `docker-tag` - Tags Docker images.
- `docker-push` - Pushes Docker images to an image store, like the Docker Hub.
- `docker-save` - Saves the Docker image to a file.

### AWS

To alow Packer to access your IAM user credentials, set your AWS access key ID as an environment variable.

```bash
export AWS_ACCESS_KEY_ID="<YOUR_AWS_ACCESS_KEY_ID>"
export AWS_SECRET_ACCESS_KEY="<YOUR_AWS_SECRET_ACCESS_KEY>"

# or
packer validate .
packer fmt .
AWS_PROFILE=yourprofile packer build .
```

## Provisioners

### shell

inline

```json
"provisioners": [{
  "type": "shell",
  "inline": [
    "sudo apt−get −y install nginx",
    "sudo mkdir −p /var/www/website"
  ]
}]
```

single script

```json
"provisioners": [{
  "type": "shell",
  "script": "install.sh"
}]
```

multiple script

```json
"provisioners": [{
  "type": "shell",
  "scripts": [
    "install.sh",
    "post−install.sh"
  ]
}]
```

### file

The `file` provisioner uploads files, via Packer’s communicators, by default SSH from our local host to the remote host. The `file` provisioner is usually used in conjunction with the `shell` provisioner: the `file` provisioner uploads a file then the `shell` provisioner manipulates the uploaded file.

file

```json
"provisioners": [
  {
    "type": "file",
    "source": "index.html",
    "destination": "/tmp/index.html"
  },
  {
    "type": "shell",
    "scripts": [
      "install.sh",
      "post−install.sh"
    ]
  }
]
```

directory

```json
"provisioners": [
  {
    "type": "file",
    "source": "website",
    "destination": "/tmp"
  },
  {
    "type": "shell",
    "scripts": [
      "install.sh",
      "post−install.sh"
    ]
  }
]
```

**TIP** You can also upload symbolic links with Packer but most provisioners will treat them as regular files.

## Logging

```bash
export PACKER_LOG=1

# log to file instead of sterr
export PACKER_LOG_FILE=/tmp/packer.log
```

Unfortunately, the `-debug` and `-machine-readable` flags are incompatible, so splitting logs is not an option.
It’s wise to build an individual source when you need the `-debug` flag. Say, for example, we only want to build our
QEMU example from our sample template. We can do this with the `-only` option:

```bash
packer build -debug -only 'qemu.qemu.hello-base-streams'
```
