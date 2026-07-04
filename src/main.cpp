// src/main.cpp
#include <iostream>

// 希望通りの綺麗なインクルード
#include "modA/modA.hpp"
#include "modB/modB.hpp"

int main() {
    helloFromModuleA();
    helloFromModuleB();
    return 0;
}
