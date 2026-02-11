#!/bin/bash

export DELPHES_PATH=/eos/user/s/svashish/delphes
export PATH=$DELPHES_PATH/bin:$PATH
export LD_LIBRARY_PATH=$DELPHES_PATH/lib:$LD_LIBRARY_PATH

K4SIMDELPHES_DIR=/eos/user/s/svashish/k4SimDelphes
BUILD_DIR=/home/svashish/build
INSTALL_DIR=/home/svashish/install


echo "Cleaning previous build/install..."
rm -rf $BUILD_DIR $INSTALL_DIR
mkdir -p $BUILD_DIR $INSTALL_DIR
cd $BUILD_DIR

echo "Configuring k4SimDelphes with local Delphes..."
cmake  $K4SIMDELPHES_DIR \
  -DCMAKE_INSTALL_PREFIX=$INSTALL_DIR \
  -DCMAKE_PREFIX_PATH=$DELPHES_PATH \
  -DDELPHES_DIR=$DELPHES_PATH

echo "Building k4SimDelphes..."
make -j8
make install

export LD_LIBRARY_PATH=$INSTALL_DIR/lib:$LD_LIBRARY_PATH
export PATH=$INSTALL_DIR/bin:$PATH

echo "Checking linked Delphes library..."
ldd $INSTALL_DIR/bin/DelphesHepMC_EDM4HEP | grep libDelphes

# Run DelphesHepMC_EDM4HEP with the specified input and output files
echo "Running DelphesHepMC_EDM4HEP..."
DelphesHepMC_EDM4HEP  /eos/user/s/svashish/delphes/cards/IDEA/card_IDEA.tcl \
                      /eos/user/s/svashish/delphes/cards/IDEA/edm4hep_IDEA.tcl \
                      /eos/user/s/svashish/FCCAnalyses/examples/FCCee/bsm/LLPs/Stau/edm4hep_output/FCCee_110_stau_3m_ctau_ecm_240_changed_delphes.root \
                      /eos/user/s/svashish/MG5_aMC_v3_6_6/FCCee_110_stau_3m_ctau_ecm_240/Events/run_01/tag_1_pythia8_events.hepmc

echo "Done. Output written to $OUTPUT_ROOT"