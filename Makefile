.PHONY: build run docker-build clean

build:
	npm install

run:
	REDIS_HOST=localhost CATALOGUE_URL=http://localhost:8002 node server.js

docker-build:
	docker build -t 633788536644.dkr.ecr.us-east-1.amazonaws.com/cart .
	docker push 633788536644.dkr.ecr.us-east-1.amazonaws.com/cart

clean:
	rm -rf node_modules

helm-install:
	helm repo add roboshop s3://rdb90-helm/ --force-update
	helm repo update
	helm upgrade -i cart roboshop/roboshop -f helm/$(env).yaml

