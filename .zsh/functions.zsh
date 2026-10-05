# chafa set the background of img that will showd
# usage: 
#   1.set white background: chab image.png
#   2.set black background: chab image.png black
chab() {
    local bg_color="${2:-ffffff}"
    chafa --bg "$bg_color" --size --threshold 1 "$1"
}

