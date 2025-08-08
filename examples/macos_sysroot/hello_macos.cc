#include <iostream>
#include <CoreFoundation/CoreFoundation.h>

int main() {
    std::cout << "Hello from macOS with sysroot!" << std::endl;
    
    // Use a CoreFoundation function to verify sysroot is working
    CFStringRef hello = CFSTR("Hello from CoreFoundation!");
    if (hello) {
        std::cout << "Successfully created CFString" << std::endl;
    }
    
    return 0;
}