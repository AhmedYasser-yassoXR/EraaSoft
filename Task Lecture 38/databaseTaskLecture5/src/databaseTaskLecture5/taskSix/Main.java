package databaseTaskLecture5.taskSix;

public class Main {
    public static void main(String[] args) {
        try {
            Language french = Language.insert(1, "French");

            // One language, two teachers.
            Teacher mona = Teacher.insert(1, "Mona", 8500.0, french);
            Teacher ali = Teacher.insert(2, "Ali", 9500.0, french);

            System.out.println(french);
            System.out.println(mona);
            System.out.println(ali);
        } catch (IllegalArgumentException e) {
            System.out.println("Rejected: " + e.getMessage());
        }
    }
}
