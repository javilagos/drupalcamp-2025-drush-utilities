# #ddev-generated
# To make this file active you can either
# cp bash_aliases.example .bash_aliases
# or ln -s bash_aliases.example .bash_aliases

eval "$(/var/www/html/vendor/bin/drush.php completion bash)"
complete -F _sf_drush.php drush
