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
	curl --cacert ./certs/ca.crt --resolve web.example.com:443:172.17.64.99 https://web.example.com/


test:	test1 test2
	echo ok

test1:
	vagrant halt lb0
	make access
	make access
	make access
	vagrant up lb0

test2:
	vagrant halt lb1
	make access
	make access
	make access
	vagrant up lb1

