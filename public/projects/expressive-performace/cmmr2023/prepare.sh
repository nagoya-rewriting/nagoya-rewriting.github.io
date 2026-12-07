#!/bin/env bash

### invoke `prepare.sh 49`, 49 is a number of score in GTTM database
###     http://gttm.jp/gttm

if [ x$1 = x ]; then
  echo "Usage: prepare.sh NUM"
  exit 1
fi

ScoreID=$1
GttmDir=gttm
GttmURL="http://gttm.jp/gttm/wp-content/uploads/2015/12"
FetchCmd=wget
Xml2humCom=xml2hum
Kern2dmCom=kern2dm

if [ ! -f $GttmDir/$ScoreID.zip ]; then
  (cd $GttmDir ;
   echo "Downloading $ScoreID.zip" ;
   $FetchCmd $GttmURL/$ScoreID.zip
  );
fi

if [ ! -d $GttmDir/$ScoreID ]; then
  (cd $GttmDir ;
   echo "Expanding $ScoreID.zip" ;
   unzip $ScoreID.zip
  );
fi
  
  mkdir -p $ScoreID;
  ScoreName=`basename $GttmDir/$ScoreID/${ScoreID}_*.xml`
  echo "Copying necessary files into $ScoreID/ for"
  echo "  ${ScoreName%.*}"
  touch "$ScoreID/${ScoreName%.*}.txt"
  cp "$GttmDir/$ScoreID/${ScoreName}" $ScoreID/score.xml
  $Xml2humCom "$ScoreID/score.xml" $ScoreID/score.kern
  cp $GttmDir/$ScoreID/TS-$ScoreID.xml $ScoreID/TS.xml
  cp $GttmDir/$ScoreID/PR-$ScoreID.xml $ScoreID/PR.xml

  echo "Producing mus"
  (cd $ScoreID;
   for i in 0 1 2 3 4; do
     echo $Kern2dmCom score.kern TS.xml $i $ScoreID-TS-$i.mus; 
     $Kern2dmCom score.kern TS.xml $i $ScoreID-TS-$i.mus; 
     echo $Kern2dmCom score.kern PR.xml $i $ScoreID-PR-$i.mus; 
     $Kern2dmCom score.kern PR.xml $i $ScoreID-PR-$i.mus; 
   done
  )
