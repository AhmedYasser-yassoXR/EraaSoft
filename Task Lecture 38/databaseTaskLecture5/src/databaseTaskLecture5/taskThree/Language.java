package databaseTaskLecture5.taskThree;

import java.util.ArrayList;
import java.util.List;

public class Language {
    private static final ArrayList<Language> languages = new ArrayList<>();

    private int id;
    private String name;

    private Language(int id, String name) {
        setId(id);
        setName(name);
    }

    public static Language insert(int id, String name) {
        Language language = new Language(id, name);
        languages.add(language);
        return language;
    }

    public static List<Language> getAll() {
        return List.copyOf(languages);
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

    // A teacher stores the language, so the reverse list always stays current.
    public List<Teacher> getTeachers() {
        ArrayList<Teacher> teachers = new ArrayList<>();
        for (Teacher teacher : Teacher.getAll()) {
            if (teacher.getLanguage() == this) {
                teachers.add(teacher);
            }
        }
        return List.copyOf(teachers);
    }

    @Override
    public String toString() {
        return "Language{id=" + id + ", name=" + name
                + ", teachers=" + getTeachers().size() + "}";
    }
}
