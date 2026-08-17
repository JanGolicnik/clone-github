# clone-github

clones all ur repos

stolen from [https://stackoverflow.com/questions/19576742/how-to-clone-all-repos-at-once-from-github](https://stackoverflow.com/questions/19576742/how-to-clone-all-repos-at-once-from-github)

## setup

install gh and autenticate

modify the script with the folder u want the repos to land in

use cron

  crontab -e

  30 3 * * * /home/path/to/script/run.sh >> /home/path/to/script/log.log 2>&1
