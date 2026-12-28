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

# The system is already whole when this fails, and still nobody can use it.
%post --erroronfail
echo "Hay una vía de agua" > /dev/ttyS0 &
sleep 2
exit 1
%end
