FROM nginx:1.27-alpine

# Same file set tools/publish.sh ships to GitHub Pages
COPY index.html style.css logo.svg favicon.svg favicon.ico og_image.jpg og_image.png \
     main.js model.js view.js audio.js midi.js sample_list.js /usr/share/nginx/html/
COPY samples /usr/share/nginx/html/samples

EXPOSE 80
