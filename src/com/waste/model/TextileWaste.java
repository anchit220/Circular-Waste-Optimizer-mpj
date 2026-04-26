package com.waste.model;

public class TextileWaste extends WasteItem {

    public TextileWaste(String name, double weight) {
        super(name, weight, "Textile");
    }

    @Override
    public String getRecommendation() {
        return "Donate / Upcycle";
    }

    @Override
    public double getCO2() {
        return 0.9 * weight;
    }

    @Override
    public int getScore() {
        return 78;
    }
}