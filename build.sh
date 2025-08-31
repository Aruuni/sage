#!/bin/bash
CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo $CURRENT_DIR
virtualenv --python=python3.8 ~/venvpy38
source ~/venvpy38/bin/activate

cd $CURRENT_DIR
python -m pip install --upgrade "pip<23" "setuptools==57.5.0" "wheel<0.38"
pip install --no-deps -r requirements.txt
pip install -r requirements.txt
pip install -e .
deactivate

cd sage_rl
bash build.sh
bash set_sysctl.sh

cd "$CURRENT_DIR/sage_rl"
bash cp_models.sh
