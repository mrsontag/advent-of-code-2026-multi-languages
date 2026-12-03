#include <iostream>
#include <string>

std::string greeting() { return "Hello World!"; }

int main() {
    if (greeting() != "Hello World!") {
        std::cerr << "FAIL: unexpected greeting: " << greeting() << "\n";
        return 1;
    }
    std::cout << "ok\n";
}
