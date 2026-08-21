echo " ------------------------------------"
echo "| johndoemnika's debian setup script |"
echo " ------------------------------------"
bar()
{
	echo "#############################################################################"
}
read -p "Do you want to start the installation script [y/n] : " start
if [ "$start" = "y" ]; then
	bar
	echo "installation of the debian packages"
	bar
	sudo apt install krita vlc obs-studio flatpak riseup-vpn python3 python3-pip
	bar
	echo "installation of librewolf "
	bar
	sudo apt update && sudo apt install extrepo -y
	sudo extrepo enable librewolf && sudo extrepo update librewolf
	sudo apt update && sudo apt install librewolf -y
	bar
	echo "setting up flathub"
	bar
	flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
	echo " set up flathub"
	bar
	echo "installing flathub packages"
	bar
	sudo flatpak install dev.vencord.Vesktop com.vscodium.codium com.github.wwmm.easyeffects
	bar
	read -p "do you want to skip the videogames installation [y/n] : " skipgameinstall
	bar
	if [ "$skipgameinstall" = "n" ]; then
		echo "installing videogames"
		sudo flatpak install org.prismlauncher.PrismLauncher org.vinegarhq.Sober
	elif [ "$skipgameinstall" = "y" ]; then
		echo "skipping game installation"
	else
		echo "invalid choice"

	fi
	bar
	echo "Installation done !"
elif [ "$start" = "n" ]; then
	echo "exiting"
	exit
else
echo "invalid choice"

fi
