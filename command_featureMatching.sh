#!/usr/bin/env bash

/home/dm/projetos/meshroom/Meshroom-2025.1.0/aliceVision/bin/aliceVision_featureMatching \
    --input "E:/3D_APT/Estudo_de_video_360/migracao_mesh2025/MeshroomCache/CameraInit/dd36d5c0631ad1a6e4dc79070b8e0126cf2e3de0/cameraInit.sfm" \
	--featuresFolders "E:/3D_APT/Estudo_de_video_360/migracao_mesh2025/MeshroomCache/FeatureExtraction/0683014e1b1adf445d1a6d00b16e43e29bc922e1" \
	--imagePairsList "E:/3D_APT/Estudo_de_video_360/migracao_mesh2025/MeshroomCache/ImageMatching/26372308640ff74bc34ed688193a6f4fef522ada/imageMatches.txt" \
	--describerTypes "sift" \
	--photometricMatchingMethod "ANN_L2" \
	--geometricEstimator "acransac" \
	--geometricFilterType "fundamental_matrix" \
	--distanceRatio 0.8 \
	--maxIteration 2048 \
	--geometricError 0.0 \
	--knownPosesGeometricErrorMax 5.0 \
	--minRequired2DMotion -1.0 \
	--maxMatches 0 \
	--savePutativeMatches False \
	--crossMatching False \
	--guidedMatching False \
	--matchFromKnownCameraPoses False \
	--exportDebugFiles False \
	--verboseLevel "info" \
	--output "E:/3D_APT/Estudo_de_video_360/migracao_mesh2025/MeshroomCache/FeatureMatching/1846ba2bfb7414c61787bc5e6f74fa0ffd4dbb66" \
	--rangeStart 0 \
	--rangeSize 20 \