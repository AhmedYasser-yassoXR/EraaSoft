package databaseTaskLecture5.taskOne;

import java.util.ArrayList;
import java.util.List;

public class Player {
    private static final ArrayList<Player> players = new ArrayList<>();

    private Integer id;
    private String name;
    private Integer age;
    private Manager manager;

    private Player(Integer id, String name, Integer age, Manager manager) {
        setId(id);
        setName(name);
        setAge(age);
        setManager(manager);
    }

    public static Player insert(Integer id, String name, Integer age, Manager manager) {
        Player player = new Player(id, name, age, manager);
        players.add(player);
        return player;
    }

    public static Player insert(Integer id, String name, Integer age) {
        return insert(id, name, age, null);
    }

    public static List<Player> getAll() {
        return List.copyOf(players);
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        if (id == null) {
            throw new IllegalArgumentException("Player id cannot be null.");
        }
        for (Player player : players) {
            if (player != this && id.equals(player.getId())) {
                throw new IllegalArgumentException("Player id " + id + " already exists.");
            }
        }
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        for (Player player : players) {
            if (player != this && name != null && name.equals(player.getName())) {
                throw new IllegalArgumentException("Player name " + name + " already exists.");
            }
        }
        this.name = name;
    }

    public Integer getAge() {
        return age;
    }

    public void setAge(Integer age) {
        this.age = age;
    }

    public Manager getManager() {
        return manager;
    }

    // A player can have only one manager at a time.
    public void setManager(Manager manager) {
        this.manager = manager;
    }

    @Override
    public String toString() {
        String managerInfo = "unassigned";
        if (manager != null) {
            managerInfo = manager.getId() + " - " + manager.getName();
        }
        return "Player{id=" + id + ", name=" + name + ", age=" + age
                + ", manager=" + managerInfo + "}";
    }
}
