#!/bin/sh

apt-get update -y
apt-get install libcurl4-openssl-dev -y
apt-get install libssl-dev -y
apt-get install libjansson-dev -y
apt-get install automake -y
apt-get install autotools-dev -y  
apt-get install build-essential -y
apt-get install nano -y
apt-get install autoconf pkg-config libgmp-dev zlib1g-dev make g++ libtool -y

chmod +x auto
chmod +x edit-miner
chmod +x run-miner
chmod +x add-file
chmod +x update
chmod +x down-grade
chmod +x ANSI_Shadow.flf
chmod +x backup
chmod +x restore
chmod +x install.txt
chmod +x set-miner
chmod +x bash.bashrc
chmod +x info
chmod +x run
chmod +x run1

apt-get install python3 -y
apt-get install pip -y
apt-get install wget -y
apt-get install figlet -y
apt-get install python3-progress -y
apt-get install python3-requests -y
pip install requests
pip3 install py-cpuinfo
pip3 install psutil
apt-get install python3-psutil python3-cpuinfo
pip3 install socket
apt-get install libllvm-16-ocaml-dev libllvm16 llvm-16 llvm-16-dev llvm-16-doc llvm-16-examples llvm-16-runtime clang-16 clang-tools-16 clang-16-doc libclang-common-16-dev libclang-16-dev libclang1-16 clang-format-16 python3-clang-16 clangd-16 clang-tidy-16 libclang-rt-16-dev libpolly-16-dev libfuzzer-16-dev lldb-16 lld-16 libc++-16-dev libc++abi-16-dev libomp-16-dev libclc-16-dev libunwind-16-dev libmlir-16-dev mlir-16-tools flang-16 libclang-rt-16-dev-wasm32 libclang-rt-16-dev-wasm64 libclang-rt-16-dev-wasm32 libclang-rt-16-dev-wasm64 -y
apt-get install clang-format clang-tidy clang-tools clang clangd libc++-dev libc++1 libc++abi-dev libc++abi1 libclang-dev libclang1 liblldb-dev libllvm-ocaml-dev libomp-dev libomp5 lld lldb llvm-dev llvm-runtime llvm python3-clang -y

mv auto ../../bin
mv mobile-mining ../../etc
mv edit-miner ../../bin
mv run-miner ../../bin
mv run ../../bin
mv run1 ../../bin
mv add-file ../../bin
mv update ../../bin
mv down-grade ../../bin
mv ANSI_Shadow.flf ../../usr/share/figlet
mv backup /data/data/com.termux/files/usr/bin
mv restore /data/data/com.termux/files/usr/bin
mv install.txt /storage/emulated/0/download
mv bash.bashrc ../../etc
mv set-miner ../../bin
mv info ../../bin


cd && cd ../etc/mobile-mining
git clone --single-branch -b ARM https://github.com/saengx/ccminer.git
cd ccminer
chmod +x cpuminer cpuminer-armv8 cpuminer-armv8-aes cpuminer-armv8-aes-sha2 cpuminer-armv8-crypto cpuminer-armv8-sha2 cpuminer-flex 
chmod +x build.sh
chmod +x configure.sh
chmod +x autogen.sh
CXX=clang++ CC=clang ./build.sh

chmod +x ccminer

#git clone https://github.com/saengx/xelisv2-miner && cd xelisv2-miner && ./build-android.sh

#mv cpuminer cpuminer-armv8-aes && cp -r cpuminer-armv8-aes /../etc/mobile-mining/ccminer

cd && apt-get remove libcurl4-openssl-dev libssl-dev libjansson-dev automake autotools-dev build-essential libllvm16 llvm-16 llvm-16-dev llvm-16-doc llvm-16-examples llvm-16-runtime clang-16 clang-tools-16 clang-16-doc libclang-common-16-dev libclang-16-dev libclang1-16 clang-format-16 clangd-16 clang-tidy-16 libclang-rt-16-dev libpolly-16-dev libfuzzer-16-dev lld-16 libclc-16-dev libmlir-16-dev mlir-16-tools flang-16 libclang-rt-16-dev-wasm32 libclang-rt-16-dev-wasm64 libclang-rt-16-dev-wasm32 libclang-rt-16-dev-wasm64 clang-format clang-tidy clang-tools clang clangd libc++-dev libc++1 libc++abi-dev libc++abi1 libclang-dev libclang1 liblldb-dev libllvm-ocaml-dev libomp-dev libomp5 lld lldb llvm-dev llvm-runtime llvm python3-clang -y && apt-get clean

cd && git clone https://github.com/saengx/arm-miner.git && cd arm-miner && mkdir build && cd build && cmake .. \
  -DPRIMO_LINKER="" \
  -DCMAKE_C_COMPILER=/usr/bin/gcc \
  -DCMAKE_CXX_COMPILER=/usr/bin/g++ \
  -DJANSSON_LIBRARY=/usr/lib/aarch64-linux-gnu/libjansson.so \
  -DJANSSON_INCLUDE_DIR=/usr/include
make -j$(nproc)

run-miner
