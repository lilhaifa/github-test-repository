#!/usr/bin/bash

BIGLOGLINELIMIT=10000
srclog="/var/log/syslog"
DATACPY="/home/wpuser/WPITS/Neotel/data/ocsdata_sample.log"

extract_data () {

  thisfn="extract_data"
  datasrc=$1

  echo "data source is : $datasrc"  
  dsrclns=`cat $datasrc | wc -l`
  echo "lines = $dsrclns"
  dsrclni=`expr $dsrclns + 0`
  hugelogsize=`expr $BIGLOGLINELIMIT + 0`
 

  if [[ $dsrclni > $hugelogsize ]];
     then
         tail -n $BIGLOGLINELIMIT $datasrc > $DATACPY
  else 
     cp -f $datasrc $DATACPY 
  fi

  } 


#############  main thread #############

extract_data $srclog

exit 0
