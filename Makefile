.PHONY: build-images

IMAGE_PREFIX ?= myrepo/microdemo
TAG ?= latest

build-images:
	docker build -t $(IMAGE_PREFIX)-service-a:$(TAG) services/service-a
	docker build -t $(IMAGE_PREFIX)-service-b:$(TAG) services/service-b

push-images:
	# Update for your registry (ECR/GCR/DockerHub)
	echo "Push images to your registry"
