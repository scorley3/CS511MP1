#!/bin/bash

####################################################################################
# DO NOT MODIFY THE BELOW ##########################################################

/etc/init.d/ssh start
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/shared_rsa

# DO NOT MODIFY THE ABOVE ##########################################################
####################################################################################

until hdfs dfs -ls / >/dev/null 2>&1; do 
	sleep 1
done

# Start HDFS/Spark worker here
exec hdfs datanode

SPARK_HOME=/usr/local/spark
