H3 ?= 
H2 ?= 
H1 ?= 
R4 ?= 
R3 ?= 
R2 ?= 
R1 ?= 

all: routers hosts

routers:
	@docker cp scripts/router_tamehri-1.sh $(R1):/tmp/router_tamehri-1.sh
	@docker exec $(R1) sh /tmp/router_tamehri-1.sh
	@docker cp frr/router_tamehri-1.frr $(R1):/tmp/router_tamehri-1.frr
	@docker exec $(R1) vtysh -f /tmp/router_tamehri-1.frr
	@docker exec $(R1) vtysh -c 'write memory'

	@docker cp scripts/router_tamehri-2.sh $(R2):/tmp/router_tamehri-2.sh
	@docker exec $(R2) sh /tmp/router_tamehri-2.sh
	@docker cp frr/router_tamehri-2.frr $(R2):/tmp/router_tamehri-2.frr
	@docker exec $(R2) vtysh -f /tmp/router_tamehri-2.frr
	@docker exec $(R2) vtysh -c 'write memory'

	@docker cp scripts/router_tamehri-3.sh $(R3):/tmp/router_tamehri-3.sh
	@docker exec $(R3) sh /tmp/router_tamehri-3.sh
	@docker cp frr/router_tamehri-3.frr $(R3):/tmp/router_tamehri-3.frr
	@docker exec $(R3) vtysh -f /tmp/router_tamehri-3.frr
	@docker exec $(R3) vtysh -c 'write memory'

	@docker cp scripts/router_tamehri-4.sh $(R4):/tmp/router_tamehri-4.sh
	@docker exec $(R4) sh /tmp/router_tamehri-4.sh
	@docker cp frr/router_tamehri-4.frr $(R4):/tmp/router_tamehri-4.frr
	@docker exec $(R4) vtysh -f /tmp/router_tamehri-4.frr
	@docker exec $(R4) vtysh -c 'write memory'

hosts:
	@docker cp scripts/host_tamehri-1.sh $(H1):/tmp/host_tamehri-1.sh
	@docker exec $(H1) sh /tmp/host_tamehri-1.sh
	@docker cp scripts/host_tamehri-2.sh $(H2):/tmp/host_tamehri-2.sh
	@docker exec $(H2) sh /tmp/host_tamehri-2.sh
	@docker cp scripts/host_tamehri-3.sh $(H3):/tmp/host_tamehri-3.sh
	@docker exec $(H3) sh /tmp/host_tamehri-3.sh

.PHONY: routers hosts
