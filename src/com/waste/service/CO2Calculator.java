package com.waste.service;

import com.waste.model.WasteItem;
import java.util.List;

public class CO2Calculator implements Runnable {

    private List<WasteItem> items;
    public double totalCO2 = 0;

    public CO2Calculator(List<WasteItem> items) {
        this.items = items;
    }

    public void run() {
        double sum = 0;
        // Use local variable first, then assign once — avoids race condition
        for (WasteItem item : items) {
            sum += item.getCO2();
        }
        // Single assignment to shared field (thread-safe for this use case
        // since only one thread writes to totalCO2 and main thread reads
        // only after t2.join() completes)
        totalCO2 = sum;
    }
}