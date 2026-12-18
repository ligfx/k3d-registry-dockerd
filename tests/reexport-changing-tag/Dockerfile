FROM alpine:latest

# Declare the expected build argument
ARG MY_LOCAL_VAR
ENV MY_LOCAL_VAR=$MY_LOCAL_VAR

# Use it during the build
CMD ["sh", "-c", "echo \"Built with: $MY_LOCAL_VAR\""]
