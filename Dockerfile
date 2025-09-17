FROM --platform=linux/amd64 splunk/splunk:10.0.0

# Copy mongo-passthrough.sh to /opt/splunk/bin/
COPY mongo-passthrough.sh /opt/splunk/bin/

# Remove existing link that points /opt/splunk/bin/mongod to /opt/splunk/bin/mongo-7.0
RUN sudo rm -f /opt/splunk/bin/mongod

# Add new link to point /opt/splunk/bin/mongod to /opt/splunk/bin/mongo-passthrough.sh
RUN sudo ln -s /opt/splunk/bin/mongo-passthrough.sh /opt/splunk/bin/mongod

# Make the new link executable
RUN sudo chmod +x /opt/splunk/bin/mongod

RUN sudo microdnf install -y net-snmp-libs net-snmp net-snmp-agent-libs
RUN sudo ln -s /usr/lib64/libnetsnmpmibs.so.35 /usr/lib64/libnetsnmpmibs.so.31
RUN sudo ln -s /usr/lib64/libnetsnmpagent.so.35 /usr/lib64/libnetsnmpagent.so.31
RUN sudo ln -s /usr/lib64/libnetsnmp.so.35 /usr/lib64/libnetsnmp.so.31