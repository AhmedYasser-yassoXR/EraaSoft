package databaseTaskLecture5.taskOne;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

public class Manager {
    private static final ArrayList<Manager> managers = new ArrayList<>();

    private Integer id;
    private String name;
    private Double salary;

    private Manager(Integer id, String name, Double salary) {
        this.name = name;
        setId(id);  // Check the complete (id, name) pair.
        setSalary(salary);
    }

    public static Manager insert(Integer id, String name, Double salary) {
        Manager manager = new Manager(id, name, salary);
        managers.add(manager);
        return manager;
    }

    private void checkKey(Integer id, String name) {
        if (id == null) {
            throw new IllegalArgumentException("Manager id cannot be null.");
        }
        for (Manager other : managers) {
            if (other != this && id.equals(other.getId()) && Objects.equals(name, other.getName())) {
                throw new IllegalArgumentException("Manager (" + id + ", " + name + ") already exists.");
            }
        }
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        checkKey(id, this.name);
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        checkKey(this.id, name);
        this.name = name;
    }

    public Double getSalary() {
        return salary;
    }

    public void setSalary(Double salary) {
        this.salary = salary;
    }

    // One manager can have many players. Read their current assignments.
    public List<Player> getPlayers() {
        ArrayList<Player> team = new ArrayList<>();
        for (Player player : Player.getAll()) {
            // Two managers can have the same id, so compare the objects.
            if (player.getManager() == this) {
                team.add(player);
            }
        }
        return List.copyOf(team);
    }

    @Override
    public String toString() {
        return "Manager{id=" + id + ", name=" + name + ", salary=" + salary
                + ", players=" + getPlayers().size() + "}";
    }
}
