package com.waste.model;

public abstract class WasteItem {
    protected String name;
    protected double weight;
    protected String category;

    public WasteItem(String name, double weight, String category) {
        this.name = name;
        this.weight = weight;
        this.category = category;

    }

    public abstract String getRecommendation();

    public abstract double getCO2();

    public abstract int getScore();

    public String getName() {
        return name;
    }

    public double getWeight() {
        return weight;
    }

    public String getCategory() {
        return category;
    }
}