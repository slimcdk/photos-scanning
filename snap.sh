#!/bin/bash
COUNT=10
OUTPUT_DIR="./SR_Stack_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$OUTPUT_DIR"

echo "Capturing $COUNT images into $OUTPUT_DIR..."

for i in $(seq 1 $COUNT); do
    gphoto2 --capture-image-and-download \
            --filename "$OUTPUT_DIR/SR_Shot_%n-$i.CR2"
    sleep 0.5 # Pause to allow for slight vibration/buffer clearing
done
echo "Capture sequence complete."