#!/bin/bash

# === Environment ===
DELPHES_PATH=/eos/home-s/svashish/delphes
K4_INSTALL=/eos/home-s/svashish/k4stuff/install

export PATH=$K4_INSTALL/bin:$DELPHES_PATH/bin:$PATH
export LD_LIBRARY_PATH=$K4_INSTALL/lib64:$K4_INSTALL/lib:$DELPHES_PATH/lib:$LD_LIBRARY_PATH

# === Delphes cards ===
CARD_TCL=$DELPHES_PATH/cards/IDEA/card_IDEA.tcl
EDM4HEP_TCL=$DELPHES_PATH/cards/IDEA/edm4hep_IDEA.tcl

# === Output directory ===
OUTPUT_DIR=/eos/home-s/svashish/FCCAnalyses/examples/FCCee/bsm/LLPs/Stau/output/edm4hep_output_2003/
mkdir -p $OUTPUT_DIR

# === List of samples ===
SAMPLES=(

# # 3 m
# FCCee_119_stau_3m_ctau_ecm_240

# # # 4m
# FCCee_118_stau_4m_ctau_ecm_240
FCCee_119_stau_4m_ctau_ecm_240

# # needs redo:
# FCCee_118_stau_6m_ctau_ecm_240
# FCCee_119_stau_6m_ctau_ecm_240

# 10 m
# FCCee_100_stau_10m_ctau_ecm_240
# FCCee_105_stau_10m_ctau_ecm_240
# FCCee_110_stau_10m_ctau_ecm_240 ## this uses run06
# FCCee_115_stau_10m_ctau_ecm_240
# FCCee_118_stau_10m_ctau_ecm_240
# FCCee_119_stau_10m_ctau_ecm_240

# # # --- New 20 m lifetime for all masses ---
# FCCee_100_stau_20m_ctau_ecm_240
# FCCee_105_stau_20m_ctau_ecm_240
# FCCee_110_stau_20m_ctau_ecm_240
# FCCee_115_stau_20m_ctau_ecm_240
# FCCee_118_stau_20m_ctau_ecm_240
# FCCee_119_stau_20m_ctau_ecm_240
)


# === Loop over all samples ===
for SAMPLE in "${SAMPLES[@]}"; do

    INPUT_HEPMC=/eos/user/s/svashish/MG5_aMC_v3_6_6/${SAMPLE}/Events/run_03/tag_1_pythia8_events.hepmc
    OUTPUT_ROOT=$OUTPUT_DIR/${SAMPLE}.root
    
    if [ -f "$OUTPUT_ROOT" ]; then
        echo "Output already exists, skipping $SAMPLE"
        continue
    fi

    echo "----------------------------------------------------"
    echo "Running Delphes for sample: $SAMPLE"
    echo "INPUT: $INPUT_HEPMC"
    echo "OUTPUT: $OUTPUT_ROOT"
    echo "----------------------------------------------------"

    $K4_INSTALL/bin/DelphesHepMC_EDM4HEP $CARD_TCL $EDM4HEP_TCL $OUTPUT_ROOT $INPUT_HEPMC || true

done

echo "All samples processed!"