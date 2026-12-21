package databaseTaskLecture5.taskFive;

import java.util.List;

public class Main {
    public static void main(String[] args) {
        try {
            Doctor ahmed = Doctor.insert(1, "Ahmed", 12000.0);
            Doctor sara = Doctor.insert(2, "Sara", 15000.0);

            // Ali sees two doctors. Ahmed treats two patients.
            Patient ali = Patient.insert(1, "Ali", 25, List.of(ahmed, sara));
            Patient mona = Patient.insert(2, "Mona", 30, List.of(ahmed));

            System.out.println(ahmed);
            System.out.println(sara);
            System.out.println(ali);
            System.out.println(mona);
        } catch (IllegalArgumentException e) {
            System.out.println("Rejected: " + e.getMessage());
        }
    }
}
