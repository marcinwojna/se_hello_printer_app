SERVICE_NAME=hello-world-printer
DOCKER_IMG_NAME=$(SERVICE_NAME)
USERNAME=marcinwojna
TAG=$(USERNAME)/$(DOCKER_IMG_NAME)

.PHONY: deps run test test_verbose lint docker_build docker_run docker_stop docker_start docker_push docker_remove
.DEFAULT_GOAL := test

deps:
	pip install -r requirements.txt; \
	pip install -r test_requirements.txt

run:
	python main.py

test:
	PYTHONPATH=. py.test

test_verbose:
	PYTHONPATH=. py.test --verbose -s

lint:
	flake8 hello_world test

docker_build:
	docker build -t $(DOCKER_IMG_NAME) .

docker_run: docker_build
	docker run \
		--name $(SERVICE_NAME)-dev \
		-p 5000:5000 \
		-d $(DOCKER_IMG_NAME)

docker_stop:
	docker stop $(SERVICE_NAME)-dev

docker_start:
	docker start $(SERVICE_NAME)-dev

docker_push: docker_build
	docker tag $(DOCKER_IMG_NAME) $(TAG); \
	docker push $(TAG)

docker_remove:
	docker rm $(SERVICE_NAME)-dev
