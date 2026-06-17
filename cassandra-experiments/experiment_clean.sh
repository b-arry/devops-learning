#!/bin/bash
NODE="cassandra-node1"
STRESS="/opt/cassandra/tools/bin/cassandra-stress"
RESULTS="/opt/cassandra/results_clean.csv"
RFS=(1 2 3)
WRITES=10000
THREADS=(10 50 100)
CLS=("ONE" "QUORUM" "ALL")

#warm-up pass (not recorded)
echo "Running warm-up pass..."
$STRESS write n=10000 cl=QUORUM -rate threads=10 2>/dev/null
sleep 60

#CSV HEADER
echo "rf,consistency_level,op_rate,latency_mean,timestamp" > $RESULTS

for RF in "${RFS[@]}"; do

	#set up keyspaces
	cqlsh -e "DROP KEYSPACE IF EXISTS keyspace1; CREATE KEYSPACE keyspace1 WITH replication = {'class': 'SimpleStrategy', 'replication_factor': $RF};"

	sleep 15

	for CL in "${CLS[@]}"; do

		#Flush cache
		nodetool flush
		sleep 60

		echo "RUNNING RF$RF / $CL"

		OUTPUT=$($STRESS write n=$WRITES cl=$CL -rate threads=10 2>/dev/null)

		OP_RATE=$(echo "$OUTPUT" | grep "Op rate" | head -1 | awk -F: '{print $2}' | awk '{print $1}' | tr -d ',')
		LAT_MEAN=$(echo "$OUTPUT" | grep "Latency mean" | head -1 | awk -F: '{print $2}' | awk '{print $1}' | tr -d ',')
		TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
		echo "RF$RF,$CL,$OP_RATE,$LAT_MEAN,$TIMESTAMP" >> $RESULTS

	done

done

echo "Done! Results in $RESULTS"
