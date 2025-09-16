FROM drupal:11-fpm

ENV PATH="/var/www/vendor/bin:${PATH}"
RUN apt update && apt install bash-completion
RUN cat << 'EOF' >> /etc/bash.bashrc
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi
EOF
RUN echo 'eval "$(/var/www/vendor/bin/drush.php completion bash)"' >> /etc/bash.bashrc
RUN echo 'complete -F _sf_drush.php drush' >> /etc/bash.bashrc
WORKDIR /var/www/html
