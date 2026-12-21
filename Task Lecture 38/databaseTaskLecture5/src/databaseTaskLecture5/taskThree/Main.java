package databaseTaskLecture5.taskThree;

public class Main {
    public static void main(String[] args) {
        try {
            Language english = Language.insert(1, "English");

            // One language, two teachers.
            Teacher ahmed = Teacher.insert(1, "Ahmed", 8500.0, english);
            Teacher sara = Teacher.insert(2, "Sara", 9500.0, english);

            System.out.println(english);
            System.out.println(ahmed);
            System.out.println(sara);
        } catch (IllegalArgumentException e) {
            System.out.println("Rejected: " + e.getMessage());
        }
    }
}
