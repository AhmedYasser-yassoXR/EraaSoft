package databaseTaskLecture5.taskFour;

import java.util.ArrayList;
import java.util.List;

public class Phone {
    private static final ArrayList<Phone> phones = new ArrayList<>();

    private int id;
    private String phoneNumber;

    private Phone(int id, String phoneNumber) {
        setId(id);
        setPhoneNumber(phoneNumber);
    }

    public static Phone insert(int id, String phoneNumber) {
        Phone phone = new Phone(id, phoneNumber);
        phones.add(phone);
        return phone;
    }

    public static List<Phone> getAll() {
        return List.copyOf(phones);
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public Employee getEmployee() {
        for (Employee employee : Employee.getAll()) {
            if (employee.getPhone() == this) {
                return employee;
            }
        }
        return null;
    }

    public void setEmployee(Employee employee) {
        if (employee == null) {
            throw new IllegalArgumentException("An employee is required.");
        }
        employee.setPhone(this);
    }

    @Override
    public String toString() {
        Employee owner = getEmployee();
        String name = owner == null ? "unassigned" : owner.getName();
        return "Phone{id=" + id + ", phoneNumber=" + phoneNumber
                + ", employee=" + name + "}";
    }
}
