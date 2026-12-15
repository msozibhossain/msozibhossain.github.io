#include <iostream>
using namespace std;
int main() {
    bool on = false;         // start state
    char c;                  // p = press, w = wait
    while (cin >> c)
        if (c == 'p') on = !on;
    cout << (on ? "accept" : "reject");
}
