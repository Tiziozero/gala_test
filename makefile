all: server
client: *.gala
	galac client.gala -l:/usr/lib/x86_64-linux-gnu/libssl.so.3 -l:/usr/lib/x86_64-linux-gnu/libcrypto.so.3 -o:client
	./client

server: *.gala
	galac main.gala -l:/usr/lib/x86_64-linux-gnu/libssl.so.3 -l:/usr/lib/x86_64-linux-gnu/libcrypto.so.3 -o:server
	./server

clean:
	rm server client

