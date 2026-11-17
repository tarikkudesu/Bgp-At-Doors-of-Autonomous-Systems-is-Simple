LOGIN			=	tamehri
HOST			=	
ROUTER			=	

all: build

build:
	@LOGIN=$(LOGIN) docker compose -f srcs/docker-compose.yml $@

config:
	@docker cp ./config/host.sh $(HOST):/tmp/host.sh
	@docker exec $(HOST) sh /tmp/host.sh
	@docker cp ./config/router.sh $(ROUTER):/tmp/router.sh
	@docker exec $(ROUTER) sh /tmp/router.sh

.PHONY: build config
