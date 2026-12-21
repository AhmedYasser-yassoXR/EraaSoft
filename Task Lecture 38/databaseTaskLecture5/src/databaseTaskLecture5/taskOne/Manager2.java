package databaseTaskLecture5.taskOne;

import java.util.ArrayList;

public class Manager2 {
    private static final ArrayList<Manager2> managers = new ArrayList<>();

    private Integer id;
    private String name;
    private Integer age;

    private Manager2(Integer id, String name, Integer age) {
        setId(id);
        setName(name);
        setAge(age);
    }

    public static Manager2 insert(Integer id, String name, Integer age) {
        Manager2 manager = new Manager2(id, name, age);
        managers.add(manager);
        return manager;
    }

    public Integer getId() {
        return id;
    }

    // Primary key: the id is required and unique.
    public void setId(Integer id) {
        if (id == null) {
            throw new IllegalArgumentException("Manager2 id cannot be null.");
        }
        for (Manager2 manager : managers) {
            if (manager != this && id.equals(manager.getId())) {
                throw new IllegalArgumentException("Manager2 id " + id + " already exists.");
            }
        }
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Integer getAge() {
        return age;
    }

    public void setAge(Integer age) {
        this.age = age;
    }

    @Override
    public String toString() {
        return "Manager2{id=" + id + ", name=" + name + ", age=" + age + "}";
    }
}
