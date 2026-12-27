#!/usr/bin/env bash
# Starts Features Service in RESTgym: see /infrastructure/api/restgym-api.sh

source /infrastructure/api/restgym-api.sh

# OmitStackTraceInFastThrow is disabled, since Java omits the message and the stack trace of an exception thrown many times: the
# same failure would look different during a run
restgym_run_api 8080 \
    java -javaagent:/infrastructure/jacoco/org.jacoco.agent-0.8.12-runtime.jar=includes=*,output=tcpserver,port=12345,address=127.0.0.1 \
        -XX:-OmitStackTraceInFastThrow \
        -Dfile.encoding=UTF-8 \
        -jar /api/features-service-api.jar
