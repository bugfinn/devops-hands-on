
# Server configuration using a dictionary

server = {
    "name": "PixelQ",
    "environment": "development",
    "port": 3000,
    "region": "us-east-1",
    "running": True
}

print("Server:", server["name"])
print("Environment:", server["environment"])
print("Port:", server["port"])
print("Region:", server["region"])
print("Running:", server["running"])

# Update server port
server["port"] = 8080

print("Updated port:", server["port"])
