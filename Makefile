default: clean
	vagrant up

clean:
	vagrant destroy -f
	rm -rf .vagrant

