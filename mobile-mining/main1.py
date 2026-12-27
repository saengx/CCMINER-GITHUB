import os
import json
import time
import pip
import requests
from config import banner
from ipv4 import get_local_ipv4

try:
    with open("setip/ip.json", encoding="utf-8") as set:
        load = set.read()
        loads = json.loads(load)
        user = loads['user']
        file = loads['file']
    if user == "":
       user = "saengx"
    if file == "":
       file = "online"
    with open("setip/set-cpu.json", encoding="utf-8") as set:
        load = set.read()
        loads = json.loads(load)
        cpupriority = loads['cpu-priority']
    if cpupriority == "":
       cpupriority = "1"
    os.system(f"python3 connect.py")

    os.system(f"cd set-miner && mv {file}.json online.json")
    time.sleep(2)
    from progress.bar import ChargingBar
except ImportError:
    pip.main(['install', '--user', 'progress'])
    from progress.bar import ChargingBar

try:
    import requests
except ImportError:
    pip3.main(['install', '--user', 'requests'])
    import requests

localIPv4 = get_local_ipv4()    

def runOffline():
    banner()
    get_local_ipv4()
    try:
        with open("setip/ip.json", encoding="utf-8") as set:
            load = set.read()
            loads = json.loads(load)
            user = loads['user']
            file = loads['file']
        if user == "":
           user = "saengx"
        if file == "":
           file = "online"
        with open("set-miner/online.json", encoding="utf-8") as set:
            load = set.read()
            loads = json.loads(load)
            algo = loads['algo']
            pool = loads['pool']
            wallet = loads['wallet']
            password = loads['pass']
        if algo == "":
           algo = "verus"
        if pool == "":
           pool = "stratum+tcp://sg.vipor.net:5040"
        if wallet == "":
           wallet == "RBtTBgmjNCucDyoTBPhNVhMpzzbj8A1kCd"
        if password == "":
           password = "x"
        with open("set-miner/offline.json", encoding="utf-8") as set:
            load = set.read()
            loads = json.loads(load)
            name = loads['name']
            cpu = loads['cpu']
        if name == "":
           name = "Z1"
        if cpu == "":
           cpu = "8"
        solo = ["stratum+tcp://sg.vipor.net:5045"]
        print("\033[93mCONNECT USER\033[00m\n")
        print("USER =",user)
        print("file =",file)
        print("\033[1;34;40m")
        print("POOL   =",pool)
        print("ALGO   =",algo)
        print("WALLET =",wallet)
        print("PASS   =",password)
        print("NAME   =",name)
        print("CPU    =",cpu)
        print("\033[00m\n")
        if algo == "verus":
           if pool in solo:
              timer = 10800
              os.system(f"python3 cpu.py")
              os.system(f"cd && cd arm-miner && cd build && ./primo-arm-miner -a verus -o {pool} -u {wallet}.{name} -p {password} -t {cpu} --cpu-priority {cpupriority} --api-allow={localIPv4}/16 --api-bind=0.0.0.0:4068 --time-limit {timer} & cd ccminer && ./ccminer -a verus -o {pool} -u {wallet}.{name} -p {password} -d 0 --api-allow={localIPv4}/16 --api-bind=0.0.0.0:4069 --time-limit {timer}")
              time.sleep(3)
              os.system("exit & run-miner")

           else:
            timer = 10800
            os.system(f"python3 cpu.py")
            os.system(f"os.system(f"cd && cd arm-miner && cd build && ./primo-arm-miner -a verus -o {pool} -u {wallet}.{name} -p {password} -t {cpu} --cpu-priority {cpupriority} --api-allow={localIPv4}/16 --api-bind=0.0.0.0:4068 --time-limit {timer}")
            time.sleep(3)
            os.system("exit & run-miner")
        elif algo == "flex":
            timer = 10800
            os.system(f"python3 cpu.py")
            os.system(f"cd ccminer && ./cpuminer-flex -a {algo} -o {pool} -u {wallet}.{name} -p {password} -t {cpu} --cpu-affinity -1 --time-limit {timer}")
            time.sleep(3)
            os.system("exit & run-miner")       
        else:
            timer = 10800
            os.system(f"python3 cpu.py")
            os.system(f"cd ccminer && ./cpuminer-armv8-aes -a {algo} -o {pool} -u {wallet}.{name} -p {password} -t {cpu} --cpu-affinity -1 --time-limit {timer}")
            time.sleep(3)
            os.system("exit & run-miner")
    except: 
      print("\033[1;34;40m")
      os.system("figlet -f ANSI_Shadow stop ")
      print("\033[00m\n")  
while True:   
    os.system("@cls||clear")
    with ChargingBar("\033[35m Starting Your Miner\033[00m") as bar:
        for i in range(100):
            time.sleep(0.02)
            bar.next()

        runOffline()
        break
else:
        os.system("cd")
        print("\n\n\033[1;31;40mไม่พบการตั้งค่า กรุณาตั้งค่าโดยใช้คำสั่ง edit-miner\033[0m\n\n")