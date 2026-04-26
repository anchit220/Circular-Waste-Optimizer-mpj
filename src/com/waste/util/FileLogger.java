package com.waste.util;

import java.io.*;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import com.waste.model.WasteItem;

public class FileLogger {

    // CSV file will be saved in the project root folder
    private static final String LOG_FILE = "waste_sessions_log.csv";

    // Write a new session entry to CSV
    public static void logSession(int sessionId, List<WasteItem> items,
            int score, double co2) {

        File file = new File(LOG_FILE);
        boolean isNew = !file.exists();

        // FileWriter with append=true so we don't overwrite old entries
        try (FileWriter fw = new FileWriter(file, true);
                BufferedWriter bw = new BufferedWriter(fw)) {

            // Write header only if file is new
            if (isNew) {
                bw.write("SessionID,Date,ItemName,Category,Weight(kg),Recommendation,CircularityScore,CO2Saved(kg)");
                bw.newLine();
            }

            String date = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());

            for (WasteItem item : items) {
                bw.write(
                        sessionId + "," +
                                date + "," +
                                item.getName() + "," +
                                item.getCategory() + "," +
                                item.getWeight() + "," +
                                item.getRecommendation() + "," +
                                score + "," +
                                String.format("%.2f", co2));
                bw.newLine();
            }

        } catch (IOException e) {
            System.err.println("[FileLogger] ERROR writing to CSV: " + e.getMessage());
        }
    }

    // Read all past sessions from CSV - returns content as string
    public static String readLog() {
        File file = new File(LOG_FILE);
        if (!file.exists()) {
            return "No session log file found yet.";
        }

        StringBuilder sb = new StringBuilder();
        try (FileReader fr = new FileReader(file);
                BufferedReader br = new BufferedReader(fr)) {

            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line).append("\n");
            }

        } catch (IOException e) {
            System.err.println("[FileLogger] ERROR reading CSV: " + e.getMessage());
        }
        return sb.toString();
    }
}