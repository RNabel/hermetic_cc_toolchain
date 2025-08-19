#include <iostream>
#include <Foundation/Foundation.h>

int main() {
    @autoreleasepool {
        NSString* hello = @"Hello from Foundation!";
        std::cout << [hello UTF8String] << std::endl;
        
        NSDate* now = [NSDate date];
        std::cout << "Current date: " << [[now description] UTF8String] << std::endl;
    }
    return 0;
}