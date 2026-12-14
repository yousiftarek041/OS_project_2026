
#include <stdio.h>
#include <string.h>

#define MAX_TASKS 100
#define MAX_LENGTH 100

int main() {
    char tasks[MAX_TASKS][MAX_LENGTH];
    int count = 0;
    int choice;
    int i;
    int number;

    while (1) {
        printf("\n===== Task Manager =====\n");
        printf("1. Add Task\n");
        printf("2. View Tasks\n");
        printf("3. Delete Task\n");
        printf("4. Exit\n");
        printf("Enter your choice: ");

        if (scanf("%d", &choice) != 1) {
            printf("Invalid input!\n");
            break;
        }

        getchar();

        if (choice == 1) {
            if (count >= MAX_TASKS) {
                printf("Task list is full!\n");
                continue;
            }

            printf("Enter task name: ");
            fgets(tasks[count], MAX_LENGTH, stdin);
            tasks[count][strcspn(tasks[count], "\n")] = '\0';

            count++;
            printf("Task added successfully!\n");
        }

        else if (choice == 2) {
            if (count == 0) {
                printf("No tasks available.\n");
            } else {
                for (i = 0; i < count; i++) {
                    printf("%d. %s\n", i + 1, tasks[i]);
                }
            }
        }

        else if (choice == 3) {
            if (count == 0) {
                printf("No tasks to delete.\n");
                continue;
            }

            for (i = 0; i < count; i++) {
                printf("%d. %s\n", i + 1, tasks[i]);
            }

            printf("Enter task number to delete: ");
            scanf("%d", &number);

            if (number >= 1 && number <= count) {
                for (i = number - 1; i < count - 1; i++) {
                    strcpy(tasks[i], tasks[i + 1]);
                }

                count--;
                printf("Task deleted successfully!\n");
            } else {
                printf("Invalid task number.\n");
            }
        }

        else if (choice == 4) {
            printf("Goodbye!\n");
            break;
        }

        else {
            printf("Invalid choice!\n");
        }
    }

    return 0;
}
