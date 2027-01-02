	
# Managing application services

services = ["API", "Redis", "PostgreSQL"]

print("All services:", services)

# Add a new service
services.append("Worker")

print("After adding Worker:", services)

# Display first service
print("First service:", services[0])

# Count services
print("Total services:", len(services))

