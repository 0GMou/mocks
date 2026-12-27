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

%post
echo "Instalado con las respuestas del astillero" > /etc/instalado
%end
