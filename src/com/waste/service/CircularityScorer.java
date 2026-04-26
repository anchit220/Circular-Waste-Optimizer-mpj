package com.waste.service;

import com.waste.model.WasteItem;
import java.util.List;

public class CircularityScorer implements Runnable {

    private List<WasteItem> items;
    public int score = 0;

    public CircularityScorer(List<WasteItem> items) {
        this.items = items;
    }

    public void run() {
        int total = 0;
        for (WasteItem item : items) {
            total += item.getScore();
        }
        score = total / items.size();
    }
}