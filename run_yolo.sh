#!/bin/bash

IMAGE_URL="$1"

if [ -z "$IMAGE_URL" ]; then
    echo "사용법: docker run <이미지명> <IMAGE_URL>"
    exit 1
fi

wget -q "$IMAGE_URL" -O input.jpg

./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -dont_show > result.txt

cat result.txt