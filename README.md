sudo eselect repository add mikufetch-gentoo git https://github.com/1Misu-arch/mikufetch-gentoo 

sudo emaint sync -r mikufetch-gentoo 

echo "app-misc/mfetch ~amd64" | sudo tee /etc/portage/package.accept_keywords/mfetch 

sudo emerge -av app-misc/mfetch 

use it with the command "mfetch"
