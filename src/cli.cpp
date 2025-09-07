#include <iostream>
#include "../include/mp3player.hpp"
#include <chrono>
#include <thread>
using namespace std;




// cli music player
int main(int argc,const char* argv[]){
    using namespace std::chrono_literals;
    cout << Mp3Player::initMp3Player(0) << endl;
    std::string input_str="";

    Mp3Player::changeAudioDevice(2);


    auto dev = Mp3Player::getDeviceNames();
    int i = 0;
    for (auto device : dev) {
        std::cout << device << " " << i << std::endl;
        i++;
    }

    
    int rc = Mp3Player::initPlaySound("/home/rob/Music/Brainrot/backstabber - kesha [1184998591].mp3");
    cout << rc << std::endl;
    Mp3Player::startMusic();

     while(true){
         std::this_thread::sleep_for(20ms);
         // get input here
     }
}