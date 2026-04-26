package com.waste.model;

public class MetalWaste extends WasteItem {

    public MetalWaste(String name, double weight) {
        super(name, weight, "Metal");
    }

    public String getRecommendation() {
        return "Metal Recycling";
    }

    public double getCO2() {
        return 2.1 * weight;
    }

    public int getScore() {
        return 85;
    }
}