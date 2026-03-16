from mcstatus import JavaServer # type: ignore

server = JavaServer.lookup("127.0.0.1:25565")  # default port 25565
# or with custom port:
server = JavaServer.lookup("localhost:25565")

status = server.status() 
print(f"Players: {status.players.online}/{status.players.max}")
print(f"MOTD: {status.motd.to_plain()}")
print(f"Latency: {status.latency} ms")
print(f"Version: {status.version.name}")