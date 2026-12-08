#!/bin/bash
# Laura Dean
# 24/11/26

# script to download the long-read data used to generate the Sanger assembly from ENA

# make a directory to put the files in:
mkdir -p /gpfs01/home/mbzlld/data/Hoverflies/long_reads

# install globusconnectpersonal

##  # from a login node setup your endpoint (ONLY DO THIS ONCE DO NOT RUN AGAIN IT WILL OVERWRITE ~/.globusonline)
##  ./globusconnectpersonal -setup # setup a new endpoint
##  #Input a value for the Endpoint Name: LauraDean2
##  #registered new endpoint, id: c49e33f3-ed70-11f1-b359-0effc68fde15
##  #setup completed successfully

PATH=/gpfs01/home/mbzlld/software_bin/globus_connect_personal/globusconnectpersonal-3.3.2:$PATH

# start the connection in one shell
globusconnectpersonal -start # start the process

# check the status in a separate window
globusconnectpersonal -status # check the status of the connection in another window
#Globus Online:   connected
#Transfer Status: idle

# launch globus to setup a transfer once the status says connected
#conda create --name globus conda-forge::globus-cli
conda activate globus

# initiate a transfer
globus transfer \
47772002-3e5b-4fd3-b97c-18cee38d6df2:/vol1/run/ERR146/ERR14657961/m84093_240222_110753_s1.hifi_reads.bc2080.bam \
c49e33f3-ed70-11f1-b359-0effc68fde15:/gpfs01/home/mbzlld/data/Hoverflies/long_reads/m84093_240222_110753_s1.hifi_reads.bc2080.bam

# initiate a transfer
globus transfer \
47772002-3e5b-4fd3-b97c-18cee38d6df2:/vol1/run/ERR142/ERR14220438/m84098_240124_155710_s2.hifi_reads.bc2071.bam \
c49e33f3-ed70-11f1-b359-0effc68fde15:/gpfs01/home/mbzlld/data/Hoverflies/long_reads/m84098_240124_155710_s2.hifi_reads.bc2071.bam
#Message: The transfer has been accepted and a task has been created and queued for execution
#Task ID: 86a3fa40-ed71-11f1-b8f6-02ffe3faed53

22a37fdf-e8db-11f1-b775-0effc68fde15 # first endpoint i made
614cd98c-ece7-11f1-99af-0affc602d875 # second endpoint i made
c49e33f3-ed70-11f1-b359-0effc68fde15 # third endpoint i made



#############################################################
#############################################################


# try downloading with globus
globus login # then go to the url and login with my google account and paste the code
globus endpoint search "EMBL-EBI Public Data" # get the ENA endpoint
# ID                                   | Owner                | Display Name         | Domain
# -------------------------------------+----------------------+----------------------+------------------------------------
# 47772002-3e5b-4fd3-b97c-18cee38d6df2 | globus-ebi@ebi.ac.uk | EMBL-EBI Public Data | g-a8b222.dd271.03c0.data.globus.org
globus session show # to show my session information which was:
#Username           | ID                                   | Auth Time
#-------------------+--------------------------------------+---------------------
#lldean18@gmail.com | c8015e96-88c6-4ec6-a93f-eb471ce8b069 | 2026-11-24 14:52 GMT
# asked IT to make me an enpoint

##  ########################
##  # right trying to do it with globus-connect-personal as recommended by Colin
##  #mkdir -p /gpfs01/home/mbzlld/software_bin/globus_connect_personal
##  cd /gpfs01/home/mbzlld/software_bin/globus_connect_personal
##  #wget https://downloads.globus.org/globus-connect-personal/linux/stable/globusconnectpersonal-latest.tgz
##  #tar xzf globusconnectpersonal-latest.tgz
##  cd globusconnectpersonal-3.3.2
##  ./globusconnectpersonal -setup \
##  --name "LauraDean" \
##  --description "The University of Nottingham - Laura Dean" \
##  --owner "lldean18@gmail.com"
##  # registered new endpoint, id: 22a37fdf-e8db-11f1-b775-0effc68fde15
##  #setup completed successfully



#Input a value for the Endpoint Name: LauraDean2
#registered new endpoint, id: 614cd98c-ece7-11f1-99af-0affc602d875


# download Sanger PACBIO_SMRT, instrument: Revio
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220409/m84047_240122_144806_s3.hifi_reads.bc2064.bam     # run ERR14220409 library name: FILR14503650 12Gb
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220438/m84098_240124_155710_s2.hifi_reads.bc2071.bam     # run ERR14220438 library name: FILR14503657
#wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657961/m84093_240222_110753_s1.hifi_reads.bc2080.bam     # run ERR14657961 library name: FILR14503666
#wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657961/m84093_240222_110753_s1.hifi_reads.bc2080.bam.bai # run ERR14657961 library name: FILR14503666
#wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657963/m84093_240222_113928_s2.hifi_reads.bc2068.bam     # run ERR14657963 library name: FILR14503654
#wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657963/m84093_240222_113928_s2.hifi_reads.bc2068.bam.bai # run ERR14657963 library name: FILR14503654
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220413/m84093_240124_155618_s2.hifi_reads.bc2078.bam     # run ERR14220413 library name: FILR14503664
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657957/m84093_240222_110753_s1.hifi_reads.bc2065.bam     # run ERR14657957 library name: FILR14503651
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657957/m84093_240222_110753_s1.hifi_reads.bc2065.bam.bai # run ERR14657957 library name: FILR14503651
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220437/m84098_240124_152648_s1.hifi_reads.bc2069.bam     # run ERR14220437 library name: FILR14503655
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657959/m84093_240222_110753_s1.hifi_reads.bc2074.bam     # run ERR14657959 library name: FILR14503660
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657959/m84093_240222_110753_s1.hifi_reads.bc2074.bam.bai # run ERR14657959 library name: FILR14503660
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220412/m84093_240124_152554_s1.hifi_reads.bc2072.bam     # run ERR14220412 library name: FILR14503658
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657965/m84093_240222_113928_s2.hifi_reads.bc2076.bam     # run ERR14657965 library name: FILR14503662
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657965/m84093_240222_113928_s2.hifi_reads.bc2076.bam.bai # run ERR14657965 library name: FILR14503662
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657964/m84093_240222_113928_s2.hifi_reads.bc2073.bam     # run ERR14657964 library name: FILR14503659
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657964/m84093_240222_113928_s2.hifi_reads.bc2073.bam.bai # run ERR14657964 library name: FILR14503659
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657958/m84093_240222_110753_s1.hifi_reads.bc2070.bam     # run ERR14657958 library name: FILR14503656
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657958/m84093_240222_110753_s1.hifi_reads.bc2070.bam.bai # run ERR14657958 library name: FILR14503656
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220410/m84047_240122_151828_s4.hifi_reads.bc2066.bam     # run ERR14220410 library name: FILR14503652
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220411/m84093_240122_151907_s4.hifi_reads.bc2061.bam     # run ERR14220411 library name: FILR14503647
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657960/m84093_240222_110753_s1.hifi_reads.bc2079.bam     # run ERR14657960 library name: FILR14503665
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657960/m84093_240222_110753_s1.hifi_reads.bc2079.bam.bai # run ERR14657960 library name: FILR14503665
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657962/m84093_240222_113928_s2.hifi_reads.bc2067.bam     # run ERR14657962 library name: FILR14503653
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657962/m84093_240222_113928_s2.hifi_reads.bc2067.bam.bai # run ERR14657962 library name: FILR14503653

#registered new endpoint, id: 614cd98c-ece7-11f1-99af-0affc602d875


# download Sanger PACBIO_SMRT, instrument: Revio
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220409/m84047_240122_144806_s3.hifi_reads.bc2064.bam     # run ERR14220409 library name: FILR14503650 12Gb
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220438/m84098_240124_155710_s2.hifi_reads.bc2071.bam     # run ERR14220438 library name: FILR14503657
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657961/m84093_240222_110753_s1.hifi_reads.bc2080.bam     # run ERR14657961 library name: FILR14503666
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657961/m84093_240222_110753_s1.hifi_reads.bc2080.bam.bai # run ERR14657961 library name: FILR14503666
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657963/m84093_240222_113928_s2.hifi_reads.bc2068.bam     # run ERR14657963 library name: FILR14503654
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657963/m84093_240222_113928_s2.hifi_reads.bc2068.bam.bai # run ERR14657963 library name: FILR14503654
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220413/m84093_240124_155618_s2.hifi_reads.bc2078.bam     # run ERR14220413 library name: FILR14503664
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657957/m84093_240222_110753_s1.hifi_reads.bc2065.bam     # run ERR14657957 library name: FILR14503651
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657957/m84093_240222_110753_s1.hifi_reads.bc2065.bam.bai # run ERR14657957 library name: FILR14503651
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220437/m84098_240124_152648_s1.hifi_reads.bc2069.bam     # run ERR14220437 library name: FILR14503655
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657959/m84093_240222_110753_s1.hifi_reads.bc2074.bam     # run ERR14657959 library name: FILR14503660
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657959/m84093_240222_110753_s1.hifi_reads.bc2074.bam.bai # run ERR14657959 library name: FILR14503660
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR142/ERR14220412/m84093_240124_152554_s1.hifi_reads.bc2072.bam     # run ERR14220412 library name: FILR14503658
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657965/m84093_240222_113928_s2.hifi_reads.bc2076.bam     # run ERR14657965 library name: FILR14503662
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657965/m84093_240222_113928_s2.hifi_reads.bc2076.bam.bai # run ERR14657965 library name: FILR14503662
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657964/m84093_240222_113928_s2.hifi_reads.bc2073.bam     # run ERR14657964 library name: FILR14503659
wget ftp://ftp.sra.ebi.ac.uk/vol1/run/ERR146/ERR14657964/m84093_240222_113928_s2.hifi_reads.bc2073.bam.bai # run ERR14657964 library name: FILR14503659
