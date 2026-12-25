# ~/.bash_functions

{
  function aptu() {
    sudo apt update
    sudo apt upgrade
    sudo apt autoremove
    sudo apt clean
  }

  function __docker() {
    docker run \
        --interactive \
        --rm \
        --tty \
        --user "$(id -u):$(id -u)" \
        --volume "$(readlink -f ${PWD}):/sandbox" \
        --workdir /sandbox \
        "$@"
  }

  function dsh() {
    __docker initbar/lib:latest "$@"
  }

  function tcli() {
    __docker \
      --detach \
      --volume="${HOME}/.torrents:/home/ubuntu/Downloads" \
      initbar/lib:latest \
      transmission-cli \
      --blocklist \
      --encryption-preferred \
      --no-downlimit \
      --uplimit 1 \
      --verify \
      "$1"
  }

  function tclis() {
    docker ps |\
      egrep -v 'vpn|CONTAINER' |\
      awk '{print $1}' |\
      sort |\
      xargs -I{} sh -c 'PROGRESS=$(docker logs --tail 1 {} | egrep -o "(Progress: [0-9.]+%)|Seeding" | sort -u | tail -1 | sed "s/^/\[/; s/$/\]/"); echo "> Container: {} ${PROGRESS}"'
  }

  function valgrind() {
    dsh \
      valgrind \
        --leak-check=full \
        --show-leak-kinds=all \
        "$@"
  }

  function youtube-dl() {
    dsh \
      yt-dlp \
        --add-header "Origin: https://www.google.com" \
        --add-header "Referer: https://www.google.com" \
        --user-agent "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.4 Safari/605.1.15" \
        --ignore-errors \
        --no-cache-dir \
        --no-sponsorblock \
        --yes-playlist \
        "$@"
  }

  function mp3-dl() {
    dsh \
      yt-dlp \
        --audio-format mp3 \
        --audio-quality 320k \
        --extract-audio \
        --no-cache-dir \
        --no-sponsorblock \
        --verbose \
        "$@"
  }
}
