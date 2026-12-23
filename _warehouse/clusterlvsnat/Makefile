all: clean
	sh gen_keys.sh
	vagrant up
	sleep 5
	make access
	make test

clean:
	vagrant destroy -f
	rm -rf ./certs

access:
	@for i in 1 2 3 4 5; do \
		curl --cacert ./certs/ca.crt \
		     --resolve web.example.com:443:172.17.64.99 \
		     https://web.example.com/; \
	done

test:	test1 test2
	echo ok

test1:
	vagrant halt lb0
	make access
	vagrant up lb0
	make access

test2:
	vagrant halt lb1
	make access
	make access
	vagrant up lb1
	make access
