package databaseTaskLecture5.taskFour;

public class Main {
    public static void main(String[] args) {
        try {
            // One employee, one phone.
            Phone phone = Phone.insert(1, "01012345678");
            Employee ali = Employee.insert(1, "Ali", 28, phone);

            System.out.println(phone);
            System.out.println(ali);
        } catch (IllegalArgumentException e) {
            System.out.println("Rejected: " + e.getMessage());
        }
    }
}
