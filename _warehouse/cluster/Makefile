access:
	curl --cacert ./certs/ca.crt \
	--resolve web.example.com:443:172.17.64.102 \
	https://web.example.com/

	curl --cacert ./certs/ca.crt \
	--resolve web.example.com:443:172.17.64.103 \
	https://web.example.com/

	for i in $$(seq 10); do curl --cacert ./certs/ca.crt --resolve www.example.com:443:172.17.64.99 https://www.example.com/; done


all: clean
	sh gen_keys.sh
	vagrant up
	make access
	make test

state:
	vagrant ssh lb0 -c 'ip a | grep -A 10 eth1'
	vagrant ssh lb1 -c 'ip a | grep -A 10 eth1'
	ip neigh show | grep '\.99'

test:	test1 test2

test1:
	@vagrant halt lb0
	@echo "Waiting for failover..."
	@start=$$(date +%s); \
	for i in $$(seq 120); do \
	    echo "###############3"; \
	    echo "Attempt $$i: $$(date '+%H:%M:%S')"; \
	    if curl -sS -o /dev/null \
	        --connect-timeout 1 \
	        --max-time 2 \
	        --cacert ./certs/ca.crt \
	        --resolve www.example.com:443:172.17.64.99 \
	        https://www.example.com/; then \
	        end=$$(date +%s); \
	        echo "Failover completed: $$((end-start)) seconds"; \
	        break; \
	    fi; \
		sleep 1; \
	done
	ip neigh show | grep '\.99'
	echo;echo; sleep 3
	vagrant up lb0
	make state
	ip neigh show | grep '\.99'

test3:
	ip neigh flush 172.17.64.99 dev virbr0
	@vagrant halt lb1
	@echo "Waiting for failover..."
	@start=$$(date +%s); \
	for i in $$(seq 120); do \
	    echo "Attempt $$i: $$(date '+%H:%M:%S')"; \
	    if curl -sS -o /dev/null \
	        --connect-timeout 1 \
	        --max-time 2 \
	        --cacert ./certs/ca.crt \
	        --resolve www.example.com:443:172.17.64.99 \
	        https://www.example.com/; then \
	        end=$$(date +%s); \
	        echo "Failover completed: $$((end-start)) seconds"; \
	        break; \
	    fi; \
		sleep 1; \
	done
	vagrant up lb1

	make state
	ip neigh show | grep '\.99'

test2:
	vagrant halt w2
	for i in $$(seq 10); do curl --cacert ./certs/ca.crt --resolve www.example.com:443:172.17.64.99 https://www.example.com/; done
	vagrant up w2

clean:
	vagrant destroy -f
	rm -rf ./certs


ac:
	@echo "Waiting for failover..."
	@start=$$(date +%s); \
	for i in $$(seq 120); do \
	    echo "Attempt $$i: $$(date '+%H:%M:%S')"; \
	    if curl -sS -o /dev/null \
	        --connect-timeout 1 \
	        --max-time 2 \
	        --cacert ./certs/ca.crt \
	        --resolve www.example.com:443:172.17.64.99 \
	        https://www.example.com/; then \
	        end=$$(date +%s); \
	        echo "Failover completed: $$((end-start)) seconds"; \
	        break; \
	    fi; \
		sleep 1; \
	done
	ip neigh show | grep '\.99'