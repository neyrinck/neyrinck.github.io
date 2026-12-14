#!/usr/bin/env bash

# Stop on undefined variables, but allow an individual missing old file
# to produce a warning without stopping the whole transfer.
set -uo pipefail

# ------------------------------------------------------------
# EDIT THESE THREE LINES
# ------------------------------------------------------------

HOST='neyrinck@gwln1.pha.jhu.edu'
REMOTE_DIR='/home/neyrinck/public_html'
DEST="."

# ------------------------------------------------------------
# Open ONE SSH connection.  You should enter your password here
# only once; all subsequent scp commands reuse this connection.
# ------------------------------------------------------------

SOCKET="/tmp/neyrinck-scp-$$"

mkdir -p "$DEST"

echo "Opening SSH connection..."
ssh \
    -o ControlMaster=yes \
    -o ControlPath="$SOCKET" \
    -o ControlPersist=10m \
    -Nf "$HOST"

if [ $? -ne 0 ]; then
    echo "Could not establish SSH connection."
    exit 1
fi

# Close the shared connection when the script exits.
cleanup() {
    ssh -o ControlPath="$SOCKET" -O exit "$HOST" >/dev/null 2>&1 || true
    rm -f "$SOCKET"
}
trap cleanup EXIT

# ------------------------------------------------------------
# Files/directories required by the uploaded HTML pages
# ------------------------------------------------------------

items=(

    # Main site's CSS, JavaScript, fonts and images
    assets

    # Directories linked from pages
    origalaxies_files
    voboz
    TetCollapseFil2Node
    CosmicEmuLog

    # PDFs / documents / archives
    MarkNeyrinck_LiveCreatureEtherialThings.pdf
    neyrinck_cv.pdf
    neyrinck_resume.pdf
    neyrinck_resume2025.pdf
    muscle.tgz

    # Tetrahedral-collapse files
    TetrahedralCollapse.cdf
    TetrahedralCollapse.png

    # Origami / old-home-page media
    marksunset.jpg
    origami_full.png
    origami_cosmology_neyrinck.mp4
    asaboveasbelow_panel.mp3

    # Sonification page
    showdens_sm.png
    delta.mp3
    initial.mp3
    logrho.mp3
    gauss.mp3

    # xisweep / velocity-sheet pages
    millgif_1.gif
    pmgif_2.gif
    vxz.gif

    # Music page
    staff.jpg
    nernom.jpg
    nernoms.gif
    dumb.mp3
    neatdrum.mid
    phlegm.mid
    aetheria.mid
    smlove.mid
    smlove.mp3
    stockjob.mid
    jacinta.mid
    skippy.mid
    h2001.mp3
    dig.mid
    lss.mp3

    # Local Sheet / congalaxations page
    localsheet_3dprint.jpeg
    localsheet_3dprint_small.jpeg
    4cosmoldogists.png
    4cosmoldogists_small.jpeg
    localsheet.jpg
    bootes_metallicmagenta.jpeg
    bootes_metallicmagenta_small.jpeg

    # Intergalactic Rainstorms
    intergalactic_rainstorms_pandey_neyrinck.jpg
    intergalactic_rainstorms_pandey_neyrinck.pdf

    # Old picture-game page
    fatman.jpg
    fullfatman.jpg
)

# ------------------------------------------------------------
# Copy everything
# ------------------------------------------------------------

for item in "${items[@]}"; do
    echo "Copying $item ..."

    if ! scp -pr \
        -o ControlPath="$SOCKET" \
        "$HOST:$REMOTE_DIR/$item" \
        "$DEST/"; then

        echo "WARNING: could not copy $item"
    fi
done

echo
echo "Finished."