package com.waste.model;

public class OrganicWaste extends WasteItem {

    public OrganicWaste(String name, double weight) {
        super(name, weight, "Organic");
    }

    public String getRecommendation() {
        return "Compost";
    }

    public double getCO2() {
        return 0.5 * weight;
    }

    public int getScore() {
        return 90;
    }
}