lang es_ES.UTF-8
keyboard es
timezone Europe/Madrid --utc
rootpw --lock
zerombr
clearpart --all --initlabel
# Without LVM, unlike system.ks.
autopart --type=plain

%packages
@^minimal-environment
%end

%post
# The largest is its own. The others are the installer and these answers.
lsblk -dnbo SIZE | sort -n | tail -n 1 | awk '{ print $1 / 1073741824 " GiB" }' > /etc/disco
%end
