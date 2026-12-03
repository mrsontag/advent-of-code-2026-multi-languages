#include <fstream>
#include <iostream>
#include <string>
#include <vector>

int main() {
    std::string path = std::ifstream("input.txt") ? "input.txt" : "example.txt";
    std::ifstream in(path);
    std::vector<std::string> lines;
    for (std::string line; std::getline(in, line);) lines.push_back(line);
    std::cout << "C++: read " << lines.size() << " lines from " << path << "\n";
    std::cout << "Part 1: TODO\nPart 2: TODO\n";
}
