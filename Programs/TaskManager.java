
import java.util.Scanner;

public class TaskManager {

    public static void main(String[] args) {

        Scanner input = new Scanner(System.in);

        String[] tasks = new String[100];
        int count = 0;
        int choice;
        int number;

        while (true) {

            System.out.println("\n===== Task Manager =====");
            System.out.println("1. Add Task");
            System.out.println("2. View Tasks");
            System.out.println("3. Delete Task");
            System.out.println("4. Exit");
            System.out.print("Enter your choice: ");

            choice = input.nextInt();
            input.nextLine();

            if (choice == 1) {

                if (count >= 100) {
                    System.out.println("Task list is full!");
                    continue;
                }

                System.out.print("Enter task name: ");
                tasks[count] = input.nextLine();

                count++;
                System.out.println("Task added successfully!");

            }

            else if (choice == 2) {

                if (count == 0) {
                    System.out.println("No tasks available.");
                } else {
                    for (int i = 0; i < count; i++) {
                        System.out.println((i + 1) + ". " + tasks[i]);
                    }
                }

            }

            else if (choice == 3) {

                if (count == 0) {
                    System.out.println("No tasks to delete.");
                    continue;
                }

                for (int i = 0; i < count; i++) {
                    System.out.println((i + 1) + ". " + tasks[i]);
                }

                System.out.print("Enter task number to delete: ");
                number = input.nextInt();

                if (number >= 1 && number <= count) {

                    for (int i = number - 1; i < count - 1; i++) {
                        tasks[i] = tasks[i + 1];
                    }

                    count--;
                    System.out.println("Task deleted successfully!");

                } else {
                    System.out.println("Invalid task number.");
                }

            }

            else if (choice == 4) {
                System.out.println("Goodbye!");
                break;
            }

            else {
                System.out.println("Invalid choice!");
            }
        }

        input.close();
    }
}
