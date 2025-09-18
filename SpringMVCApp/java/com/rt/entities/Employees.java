package com.rt.entities;

import java.util.Arrays;

public class Employees {

    private int id;
    private String name;
    private int sal;
    private byte[] image; // ✅ Change from `byte` to `byte[]` (important!)

    // Default constructor
    public Employees() {
    }

    // Constructor for ID-only operations (like delete)
    public Employees(int id) {
        this.id = id;
    }

    // Full constructor
    public Employees(int id, String name, int sal, byte[] image) {
        this.id = id;
        this.name = name;
        this.sal = sal;
        this.image = image;
    }

    // Getters & Setters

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

    public int getSal() {
        return sal;
    }

    public void setSal(int sal) {
        this.sal = sal;
    }

    public byte[] getImage() {
        return image;
    }

    public void setImage(byte[] b) {
        this.image = b;
    }

    // Optional: Useful for debugging
    @Override
    public String toString() {
        return "Employees [id=" + id + ", name=" + name + ", sal=" + sal + ", image=" + Arrays.toString(image) + "]";
    }
}
