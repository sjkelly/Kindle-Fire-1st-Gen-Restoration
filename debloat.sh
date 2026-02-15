#!/system/bin/sh
APPS="com.imdb.mobile
com.audible.application
com.audible.application.kindle
com.amazon.dcp
com.amazon.csapp
com.amazon.kindle.facebook
com.amazon.windowshop
com.amazon.email
com.amazon.avod
com.amazon.kindle.otter
com.amazon.ags.app
com.amazon.venezia
com.amazon.venezia.intentproxy
com.amazon.kindle
com.amazon.kcp.tutorial
com.amazon.kindle.otter.oobe
com.amazon.otter.tutorial
com.amazon.kindle.otter.settings
com.adobe.flashplayer
com.amazon.videoads.shortvideocontent
com.alphonso.pulse
com.amazon.gardemanger
com.amazon.mp3"

for app in $APPS; do
    echo "Disabling $app..."
    pm disable $app
done
