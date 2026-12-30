lang es_ES.UTF-8
keyboard es
timezone Europe/Madrid --utc
rootpw --lock
zerombr
clearpart --all --initlabel
autopart --type=lvm

%packages
@^minimal-environment
%end

# Before the packages, to lose less time.
%pre-install
sleep infinity
%end
