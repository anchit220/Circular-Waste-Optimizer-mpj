package com.waste.model;

public class PaperWaste extends WasteItem {

    public PaperWaste(String name, double weight) {
        super(name, weight, "Paper");
    }

    public String getRecommendation() {
        return "Recycle";
    }

    public double getCO2() {
        return 0.8 * weight;
    }

    public int getScore() {
        return 75;
    }
}