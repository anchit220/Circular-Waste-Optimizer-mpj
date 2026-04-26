package com.waste.model;

public class EWaste extends WasteItem {

    public EWaste(String name, double weight) {
        super(name, weight, "E-Waste");
    }

    public String getRecommendation() {
        return "Responsible Disposal";
    }

    public double getCO2() {
        return 3.5 * weight;
    }

    public int getScore() {
        return 75;
    }
}