default: clean
	sh gen_keys.sh
	vagrant up
	make access
	make test

access:
	curl --cacert ./certs/ca.crt \
	--resolve web.example.com:443:172.17.64.102 \
	https://web.example.com/

	curl --cacert ./certs/ca.crt \
	--resolve web.example.com:443:172.17.64.103 \
	https://web.example.com/

	for i in $$(seq 10); do curl --cacert ./certs/ca.crt --resolve www.example.com:443:172.17.64.99 https://www.example.com/; done


test:	test1 test2

test1:
	vagrant halt lb0
	time for i in $$(seq 120); do curl  --connect-timeout 1 --cacert ./certs/ca.crt --resolve www.example.com:443:172.17.64.99 https://www.example.com/ && exit; done
	vagrant up lb0

test2:
	vagrant halt w2
	for i in $$(seq 10); do curl --cacert ./certs/ca.crt --resolve www.example.com:443:172.17.64.99 https://www.example.com/; done
	vagrant up w2

clean:
	vagrant destroy -f
	rm -rf ./certs

