sudo apt update
sudo apt install -y ncbi-blast+ bedtools golang
git clone https://github.com/evolbioinf/biobox
cd biobox
bash script/setup.sh
make
if [[ ! -d ~/bin ]]; then
    mkdir ~/bin
    source ~/.profile
fi
ln -s $(pwd)/bin/* ~/bin
