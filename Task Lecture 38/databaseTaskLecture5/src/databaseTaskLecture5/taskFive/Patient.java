package databaseTaskLecture5.taskFive;

import java.util.ArrayList;
import java.util.List;

public class Patient {
    private static final ArrayList<Patient> patients = new ArrayList<>();

    private int id;
    private String name;
    private int age;
    private final ArrayList<Doctor> doctors = new ArrayList<>();

    private Patient(int id, String name, int age, List<Doctor> doctors) {
        setId(id);
        setName(name);
        setAge(age);
        setDoctors(doctors);
    }

    public static Patient insert(int id, String name, int age, List<Doctor> doctors) {
        Patient patient = new Patient(id, name, age, doctors);
        patients.add(patient);
        return patient;
    }

    public static Patient insert(int id, String name, int age) {
        return insert(id, name, age, List.of());
    }

    public static List<Patient> getAll() {
        return List.copyOf(patients);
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

    public List<Doctor> getDoctors() {
        return List.copyOf(doctors);
    }

    public void setDoctors(List<Doctor> doctors) {
        if (doctors == null) {
            throw new IllegalArgumentException("A list of doctors is required.");
        }
        this.doctors.clear();
        for (Doctor doctor : doctors) {
            addDoctor(doctor);
        }
    }

    public void addDoctor(Doctor doctor) {
        if (doctor != null && !doctors.contains(doctor)) {
            doctors.add(doctor);
        }
    }

    @Override
    public String toString() {
        ArrayList<String> names = new ArrayList<>();
        for (Doctor doctor : doctors) {
            names.add(doctor.getName());
        }
        return "Patient{id=" + id + ", name=" + name + ", age=" + age
                + ", doctors=" + names + "}";
    }
}
