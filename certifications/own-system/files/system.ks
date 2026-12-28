lang es_ES.UTF-8
keyboard es
timezone Europe/Madrid --utc
rootpw --lock
zerombr
clearpart --all --initlabel
autopart --type=lvm
# The application turns the machine off at the end, whatever this says.
reboot

%packages
@^minimal-environment
%end

%post
echo "Instalado con las respuestas del astillero" > /etc/instalado
ip route > /etc/red
%end
