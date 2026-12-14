
#include <iostream>
#include <string>
using namespace std;

int main() {
    string tasks[100];
    int count = 0;
    int choice;
    int number;

    while (true) {
        cout << "\n===== Task Manager =====\n";
        cout << "1. Add Task\n";
        cout << "2. View Tasks\n";
        cout << "3. Delete Task\n";
        cout << "4. Exit\n";
        cout << "Enter your choice: ";

        cin >> choice;

        if (cin.fail()) {
            cout << "Invalid input!\n";
            break;
        }

        cin.ignore();

        if (choice == 1) {
            if (count >= 100) {
                cout << "Task list is full!\n";
                continue;
            }

            cout << "Enter task name: ";
            getline(cin, tasks[count]);

            count++;
            cout << "Task added successfully!\n";
        }

        else if (choice == 2) {
            if (count == 0) {
                cout << "No tasks available.\n";
            } else {
                for (int i = 0; i < count; i++) {
                    cout << i + 1 << ". " << tasks[i] << endl;
                }
            }
        }

        else if (choice == 3) {
            if (count == 0) {
                cout << "No tasks to delete.\n";
                continue;
            }

            for (int i = 0; i < count; i++) {
                cout << i + 1 << ". " << tasks[i] << endl;
            }

            cout << "Enter task number to delete: ";
            cin >> number;

            if (number >= 1 && number <= count) {
                for (int i = number - 1; i < count - 1; i++) {
                    tasks[i] = tasks[i + 1];
                }

                count--;
                cout << "Task deleted successfully!\n";
            } else {
                cout << "Invalid task number.\n";
            }
        }

        else if (choice == 4) {
            cout << "Goodbye!\n";
            break;
        }

        else {
            cout << "Invalid choice!\n";
        }
    }

    return 0;
}
