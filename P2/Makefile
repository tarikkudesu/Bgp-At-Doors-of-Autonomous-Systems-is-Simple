HOST1			?=	
HOST2			?=	
ROUTER1			?=	
ROUTER2			?=	

static:
	@docker cp ./static/host_1.sh $(HOST1):/tmp/host_1.sh
	@docker exec $(HOST1) sh /tmp/host_1.sh
	@docker cp ./static/host_2.sh $(HOST2):/tmp/host_2.sh
	@docker exec $(HOST2) sh /tmp/host_2.sh
	@docker cp ./static/router_1.sh $(ROUTER1):/tmp/router_1.sh
	@docker exec $(ROUTER1) sh /tmp/router_1.sh
	@docker cp ./static/router_2.sh $(ROUTER2):/tmp/router_2.sh
	@docker exec $(ROUTER2) sh /tmp/router_2.sh

multicast:
	@docker cp ./multicast/host_1.sh $(HOST1):/tmp/host_1.sh
	@docker exec $(HOST1) sh /tmp/host_1.sh
	@docker cp ./multicast/host_2.sh $(HOST2):/tmp/host_2.sh
	@docker exec $(HOST2) sh /tmp/host_2.sh
	@docker cp ./multicast/router_1.sh $(ROUTER1):/tmp/router_1.sh
	@docker exec $(ROUTER1) sh /tmp/router_1.sh
	@docker cp ./multicast/router_2.sh $(ROUTER2):/tmp/router_2.sh
	@docker exec $(ROUTER2) sh /tmp/router_2.sh

.PHONY: static multicast
