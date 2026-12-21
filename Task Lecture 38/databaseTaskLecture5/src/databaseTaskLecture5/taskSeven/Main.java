package databaseTaskLecture5.taskSeven;

public class Main {
    public static void main(String[] args) {
        try {
            Language german = Language.insert(1, "German");

            // One language, two teachers.
            Teacher nour = Teacher.insert(1, "Nour", 8500.0, german);
            Teacher omar = Teacher.insert(2, "Omar", 9500.0, german);

            System.out.println(german);
            System.out.println(nour);
            System.out.println(omar);
        } catch (IllegalArgumentException e) {
            System.out.println("Rejected: " + e.getMessage());
        }
    }
}
