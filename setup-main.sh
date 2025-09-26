#!/bin/bash
export JAVA_HOME=/usr/local/openjdk-8/jre

####################################################################################
# DO NOT MODIFY THE BELOW ##########################################################

ssh-keygen -t rsa -P '' -f ~/.ssh/id_rsa
cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys
chmod 0600 ~/.ssh/authorized_keys

# DO NOT MODIFY THE ABOVE ##########################################################
####################################################################################

# Setup HDFS/Spark main here

HADOOP_HOME=/usr/local/hadoop
CONFIG_DIR=$HADOOP_HOME/etc/hadoop 

SPARK_HOME=/opt/spark

cat > $CONFIG_DIR/core-site.xml << EOF 
	<configuration> 
		<property>
			<name>fs.defaultFS</name>
			<value>hdfs://main:9000</value>
		</property>
	</configuration>
EOF

cat > $CONFIG_DIR/hdfs-site.xml << EOF
	<configuration> 
		<property>
			<name>dfs.namenode.rpc-address</name>
			<value>main:9000</value>
		</property>
	</configuration>
EOF

rm -rf /tmp/hadoop-root/dfs/name
