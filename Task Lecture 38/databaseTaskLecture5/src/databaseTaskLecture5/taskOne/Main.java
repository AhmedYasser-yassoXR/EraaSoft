package databaseTaskLecture5.taskOne;

public class Main {
    public static void main(String[] args) {
        try {
            Manager ahmed = Manager.insert(1, "Ahmed", 5000.0);

            // One manager, two players.
            Player ali = Player.insert(10, "Ali", 20, ahmed);
            Player mona = Player.insert(11, "Mona", 21, ahmed);

            Manager2 omar = Manager2.insert(1, "Omar", 30);

            System.out.println(ahmed);
            System.out.println(ali);
            System.out.println(mona);
            System.out.println(omar);
        } catch (IllegalArgumentException e) {
            System.out.println("Rejected: " + e.getMessage());
        }
    }
}
