package databaseTaskLecture5.taskFive;

import java.util.ArrayList;
import java.util.List;

public class Doctor {
    private static final ArrayList<Doctor> doctors = new ArrayList<>();

    private int id;
    private String name;
    private double salary;

    private Doctor(int id, String name, double salary) {
        setId(id);
        setName(name);
        setSalary(salary);
    }

    public static Doctor insert(int id, String name, double salary) {
        Doctor doctor = new Doctor(id, name, salary);
        doctors.add(doctor);
        return doctor;
    }

    public static List<Doctor> getAll() {
        return List.copyOf(doctors);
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

    public double getSalary() {
        return salary;
    }

    public void setSalary(double salary) {
        this.salary = salary;
    }

    public List<Patient> getPatients() {
        ArrayList<Patient> patients = new ArrayList<>();
        for (Patient patient : Patient.getAll()) {
            if (patient.getDoctors().contains(this)) {
                patients.add(patient);
            }
        }
        return List.copyOf(patients);
    }

    public void addPatient(Patient patient) {
        if (patient != null) {
            patient.addDoctor(this);
        }
    }

    @Override
    public String toString() {
        return "Doctor{id=" + id + ", name=" + name + ", salary=" + salary
                + ", patients=" + getPatients().size() + "}";
    }
}
