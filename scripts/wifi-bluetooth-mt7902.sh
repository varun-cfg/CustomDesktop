# getting wifi to start working for the Mediatek mt7902 (will get native support Linux 7.1 onwards)
sudo apt install build-essential linux-headers-$(uname -r) git
git clone https://github.com/hmtheboy154/mt7902.git
cd mt7902
sudo make install
sudo make install_fw
sudo modprobe mt7902e
cd ..
ls
rm -rf mt7902

#wifi should have started working
#moving to get bluetooth to start working

git clone https://github.com/hmtheboy154/mt7902 -b bluetooth_backport btusb_mt7902
cd btusb_mt7902/
make -j8
sudo make install
sudo make install_fw
sudo rmmod btusb
suydo rmmod btmtk
sudo rmmod btmtk
sudo modprobe btusb_mt7902
cd ..
ls
rm -rf btusb_mt7902
