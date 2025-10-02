####################################################################################
# DO NOT MODIFY THE BELOW ##########################################################

FROM openjdk:8

RUN apt update && \
    apt upgrade --yes && \
    apt install ssh openssh-server --yes

# Setup common SSH key.
RUN ssh-keygen -t rsa -P '' -f ~/.ssh/shared_rsa -C common && \
    cat ~/.ssh/shared_rsa.pub >> ~/.ssh/authorized_keys && \
    chmod 0600 ~/.ssh/authorized_keys

# DO NOT MODIFY THE ABOVE ##########################################################
####################################################################################

# Setup HDFS/Spark resources here

# Hadoop environment variables
ENV HADOOP_VERSION   3.3.6
ENV HADOOP_HOME         /usr/local/hadoop
ENV HADOOP_OPTS         -Djava.library.path=/usr/local/hadoop/lib/native
ENV PATH                $PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin

ENV SPARK_HOME      /opt/spark
ENV PATH            $SPARK_HOME/bin:$PATH
ENV SCALA_VERSION 2.12.18


RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y wget libzip4 libsnappy1v5 libssl-dev && \
    wget http://downloads.apache.org/hadoop/common/hadoop-$HADOOP_VERSION/hadoop-$HADOOP_VERSION.tar.gz && \
    wget https://archive.apache.org/dist/spark/spark-3.4.1/spark-3.4.1-bin-hadoop3.tgz


RUN wget -O /tmp/scala.tgz https://downloads.lightbend.com/scala/2.12.18/scala-2.12.18.tgz \
   && tar -xvf /tmp/scala.tgz -C /usr/local/ \
   && rm /tmp/scala.tgz && \
    apt-get remove -y wget && \
    rm -rf /var/lib/apt/lists/* && \
    tar -zxf /hadoop-$HADOOP_VERSION.tar.gz && \
    rm /hadoop-$HADOOP_VERSION.tar.gz && \
    mv hadoop-$HADOOP_VERSION /usr/local/hadoop && \
    mkdir -p /usr/local/hadoop/logs && \
    tar -xzf spark-3.4.1-bin-hadoop3.tgz -C /opt/ && \
    ln -s /opt/spark-3.4.1-bin-hadoop3 /opt/spark

ENV SCALA_HOME /usr/local/scala-2.12.18
ENV PATH $PATH:$SCALA_HOME/bin

COPY ./resources/spark-terasort-1.2.jar /usr/local

