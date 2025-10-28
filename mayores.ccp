#include <iostream>
#include <queue>
#include <string>
using namespace std;

struct Order {
    string name;
    Order(string n="") : name(n) {}
};

int main() {
    queue<Order> q;
    int choice;
    string name;

    cout << "Fast Food Order Queue System\n";
    cout << "Menu:\n1. Add Order\n2. Serve Order\n3. View Pending Orders\n4. Exit\n";

    while (true) {
        cout << "\nEnter choice: ";
        if (!(cin >> choice)) break;
        cin.ignore(numeric_limits<streamsize>::max(), '\\n');

        if (choice == 1) {
            cout << "Enter customer name: ";
            getline(cin, name);
            q.push(Order(name));
            cout << "Order added: " << name << "\n";
        } else if (choice == 2) {
            if (q.empty()) {
                cout << "No orders to serve.\n";
            } else {
                Order served = q.front(); q.pop();
                cout << "Serving: " << served.name << "\n";
            }
        } else if (choice == 3) {
            if (q.empty()) {
                cout << "Pending Orders: None\n";
            } else {
                cout << "Pending Orders:\n";
                queue<Order> tmp = q;
                while (!tmp.empty()) {
                    cout << tmp.front().name << "\n"; tmp.pop();
                }
            }
        } else if (choice == 4) {
            cout << "Exiting program.\n";
            break;
        } else {
            cout << "Invalid choice.\n";
        }
    }

    return 0;
}
