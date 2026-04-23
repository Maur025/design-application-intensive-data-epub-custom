#!/bin/bash
# pandoc "./src/00-introduction.md" "./src/01-section1.md" "./src/02-chapter1.md" "./src/03-chapter2.md" "./src/04-chapter3.md"\
pandoc metadata.yml ./src/*.md \
 -o "design-application-intensive-data.epub" \
 --resource-path="./src:./images" \
 --css="./src/styles.css" \
 --epub-cover-image="./images/cover.jpg" \
 --epub-embed-font="./src/fonts/Literata_18pt-Regular.ttf" \
 --epub-embed-font="./src/fonts/Literata_18pt-Bold.ttf" \
 --epub-embed-font="./src/fonts/Literata_18pt-Italic.ttf" \
 --epub-embed-font="./src/fonts/JetBrainsMono-Regular.ttf"

echo "EPUB generated successfully: design-application-intensive-data.epub"
 

