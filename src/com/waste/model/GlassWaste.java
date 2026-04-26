package com.waste.model;

public class GlassWaste extends WasteItem {

    public GlassWaste(String name, double weight) {
        super(name, weight, "Glass");
    }

    @Override
    public String getRecommendation() {
        return "Glass Recycling";
    }

    @Override
    public double getCO2() {
        return 1.5 * weight;
    }

    @Override
    public int getScore() {
        return 80;
    }
}