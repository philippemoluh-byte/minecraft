from mcstatus import JavaServer # type: ignore

server = JavaServer.lookup("localhost:8888")

status = server.status() 
print(f"Players: {status.players.online}/{status.players.max}")
print(f"MOTD: {status.motd.to_plain()}")
print(f"Latency: {status.latency} ms")
print(f"Version: {status.version.name}")