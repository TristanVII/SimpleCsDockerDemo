#!/bin/bash

#                                     Instructs the dotnet publish that we do want to publish container
dotnet publish --os linux --arch x64 /t:PublishContainer -p ContainerImageTag=1.1