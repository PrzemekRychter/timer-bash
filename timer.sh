#!/bin/bash
clear
WINDOW_ID=$(xdotool getactivewindow)
declare -A pomo_options
pomo_options["work"]="45"
pomo_options["break"]="10"

pomodoro () {
  if [ -n "$1" -a -n "${pomo_options["$1"]}" ]; then
    val=$1
    if [ -z "$2" ]; then
      minutes=${pomo_options["$val"]}
    else
      minutes=$2
    fi
    echo $val | lolcat
    timer $minutes"m"

    # If work session finished, maximize terminal
    if [ "$val" == "work" ]; then
        wmctrl -i -a $WINDOW_ID
        wmctrl -i -r $WINDOW_ID -b add,maximized_vert,maximized_horz
        echo "Work session completed at: $(date '+%H:%M:%S')" | lolcat
    fi
    
    spd-say "'$val' session done"
  else
    echo "Usage: pomodoro <work|break> [minutes]"
  fi
}

if [ "$1" == "work" ]; then
  pomodoro "work" "$2"
elif [ "$1" == "break" ]; then
  pomodoro "break" "$2"
else
  echo "Usage: ./timer.sh <work|break> [minutes]"
fi

# Install all prerequisites
: '
sudo apt install lolcat
sudo apt install wmctrl
sudo apt install xdotol
echo 'deb [trusted=yes] https://repo.caarlos0.dev/apt/ /' | sudo tee /etc/apt/sources.list.d/caarlos0.list
sudo apt update
sudo apt install timer
'
# Install prerequisites in one command
: '
sudo bash -c "apt update && apt install -y lolcat wmctrl xdotol && echo 'deb [trusted=yes] https://repo.caarlos0.dev/apt/ /' > /etc/apt/sources.list.d/caarlos0.list && apt update && apt install -y timer"
'
# Usage
: '
  ./timer.sh work     -- default work time
  ./timer.sh break    -- default break time
  ./timer.sh work 25  -- custom duration
  ./timer.sh break 5  
'  
