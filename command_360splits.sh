#!/bin/bash

./aliceVision_split360Images --input "/home/dm/projetos/remove_object/scripts/temp" --splitMode "equirectangular" --equirectangularNbSplits 8 --equirectangularSplitResolution 1200 --fov 90.0 --extension "" --verboseLevel "info" --output "/home/dm/projetos/images_after_360" --outSfMData "/home/dm/projetos/images_after_360/sfmdata/rig.sfm"



#ls /home/dm/projetos/single
echo "aliceVision_split360Images: $?"

