package com.waste.model;

public class PlasticWaste extends WasteItem {

    public PlasticWaste(String name, double weight) {
        super(name, weight, "Plastic");
    }

    public String getRecommendation() {
        return "Recycle";
    }

    public double getCO2() {
        return 1.2 * weight;
    }

    public int getScore() {
        return 70;
    }
}