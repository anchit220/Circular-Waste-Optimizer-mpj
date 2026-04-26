package com.waste.service;

import com.waste.exception.InvalidWasteException;
import com.waste.model.*;

import java.util.HashMap;
import java.util.Map;

public class RecommendationService {

    private static final Map<String, String> categoryActions = new HashMap<>();

    static {
        categoryActions.put("Organic", "Compost");
        categoryActions.put("Plastic", "Recycle");
        categoryActions.put("Metal", "Metal Recycling");
        categoryActions.put("Paper", "Paper Recycling");
        categoryActions.put("E-Waste", "Responsible Disposal");
        categoryActions.put("Glass", "Glass Recycling"); // NEW
        categoryActions.put("Textile", "Donate / Upcycle"); // NEW
    }

    public static WasteItem getWaste(String category, String name, double weight)
            throws InvalidWasteException {

        if (name == null || name.trim().isEmpty()) {
            throw new InvalidWasteException("Item name cannot be empty.");
        }
        if (weight <= 0) {
            throw new InvalidWasteException("Weight must be greater than 0. Got: " + weight);
        }
        if (!categoryActions.containsKey(category)) {
            throw new InvalidWasteException("Unknown category: " + category);
        }

        switch (category) {
            case "Organic":
                return new OrganicWaste(name, weight);
            case "Plastic":
                return new PlasticWaste(name, weight);
            case "Metal":
                return new MetalWaste(name, weight);
            case "Paper":
                return new PaperWaste(name, weight);
            case "E-Waste":
                return new EWaste(name, weight);
            case "Glass":
                return new GlassWaste(name, weight); // NEW
            case "Textile":
                return new TextileWaste(name, weight); // NEW
            default:
                throw new InvalidWasteException("Unknown category: " + category);
        }
    }

    public static String getRecommendedAction(String category) {
        return categoryActions.getOrDefault(category, "Unknown");
    }
}