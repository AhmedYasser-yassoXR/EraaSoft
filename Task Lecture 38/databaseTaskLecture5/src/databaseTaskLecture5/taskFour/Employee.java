package databaseTaskLecture5.taskFour;

import java.util.ArrayList;
import java.util.List;

public class Employee {
    private static final ArrayList<Employee> employees = new ArrayList<>();

    private int id;
    private String name;
    private int age;
    private Phone phone;

    private Employee(int id, String name, int age, Phone phone) {
        setId(id);
        setName(name);
        setAge(age);
        setPhone(phone);
    }

    public static Employee insert(int id, String name, int age, Phone phone) {
        Employee employee = new Employee(id, name, age, phone);
        employees.add(employee);
        return employee;
    }

    public static List<Employee> getAll() {
        return List.copyOf(employees);
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public Phone getPhone() {
        return phone;
    }

    public void setPhone(Phone phone) {
        if (phone == null) {
            throw new IllegalArgumentException("An employee needs a phone.");
        }
        Employee owner = phone.getEmployee();
        if (owner != null && owner != this) {
            throw new IllegalArgumentException("This phone already belongs to another employee.");
        }
        this.phone = phone;
    }

    @Override
    public String toString() {
        return "Employee{id=" + id + ", name=" + name + ", age=" + age
                + ", phone=" + phone.getPhoneNumber() + "}";
    }
}
