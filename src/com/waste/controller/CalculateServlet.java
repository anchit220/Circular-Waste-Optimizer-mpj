package com.waste.controller;

import javax.servlet.*;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import com.waste.exception.InvalidWasteException;
import com.waste.model.*;
import com.waste.service.*;
import com.waste.util.FileLogger;

public class CalculateServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession httpSession = request.getSession();

        // --- Step 1: Get items from HttpSession (added via AddItemServlet) ---
        @SuppressWarnings("unchecked")
        List<WasteItem> items = (List<WasteItem>) httpSession.getAttribute("wasteItems");

        // Fallback: if form sent directly (names/categories/weights arrays)
        if (items == null || items.isEmpty()) {
            String[] names = request.getParameterValues("name");
            String[] categories = request.getParameterValues("category");
            String[] weights = request.getParameterValues("weight");

            if (names == null || names.length == 0) {
                request.setAttribute("error", "No waste items provided.");
                request.getRequestDispatcher("index.jsp").forward(request, response);
                return;
            }

            items = new ArrayList<>();
            for (int i = 0; i < names.length; i++) {
                try {
                    double weight = Double.parseDouble(weights[i]);
                    WasteItem item = RecommendationService.getWaste(categories[i], names[i], weight);
                    items.add(item);
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "Invalid weight for item: " + names[i]);
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                    return;
                } catch (InvalidWasteException e) {
                    request.setAttribute("error", e.getMessage());
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                    return;
                }
            }
        }

        Connection con = null;
        PreparedStatement psSession = null;
        PreparedStatement psItem = null;
        PreparedStatement psUpdate = null;
        ResultSet rs = null;
        int sessionId = 0;

        try {
            // --- Step 2: DB Connection ---
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/waste_optimizer", "root", "root");

            // --- Step 3: Insert into sessions (initial placeholder row) ---
            psSession = con.prepareStatement(
                    "INSERT INTO sessions (total_items, circularity_score, co2_saved) VALUES (?, ?, ?)",
                    Statement.RETURN_GENERATED_KEYS);

            psSession.setInt(1, items.size());
            psSession.setInt(2, 0); // placeholder
            psSession.setDouble(3, 0); // placeholder
            psSession.executeUpdate();

            rs = psSession.getGeneratedKeys();
            if (rs.next()) {
                sessionId = rs.getInt(1);
            }

            // --- Step 4: Insert each waste item ---
            for (WasteItem item : items) {
                psItem = con.prepareStatement(
                        "INSERT INTO waste_items (session_id, item_name, category, weight, recommended_action) " +
                                "VALUES (?, ?, ?, ?, ?)");

                psItem.setInt(1, sessionId);
                psItem.setString(2, item.getName());
                psItem.setString(3, item.getCategory());
                psItem.setDouble(4, item.getWeight());
                psItem.setString(5, item.getRecommendation());
                psItem.executeUpdate();
            }

            // --- Step 5: Multithreading - run scorer and CO2 calc in parallel ---
            CircularityScorer scorer = new CircularityScorer(items);
            CO2Calculator co2Calc = new CO2Calculator(items);

            Thread t1 = new Thread(scorer);
            Thread t2 = new Thread(co2Calc);

            t1.start();
            t2.start();

            t1.join();
            t2.join();

            // --- Step 6: Update session row with real values ---
            psUpdate = con.prepareStatement(
                    "UPDATE sessions SET circularity_score=?, co2_saved=? WHERE session_id=?");

            psUpdate.setInt(1, scorer.score);
            psUpdate.setDouble(2, co2Calc.totalCO2);
            psUpdate.setInt(3, sessionId);
            psUpdate.executeUpdate();

            // --- Step 7: Write to CSV log (File I/O requirement) ---
            FileLogger.logSession(sessionId, items, scorer.score, co2Calc.totalCO2);

            // --- Step 8: Clear session item list ---
            httpSession.removeAttribute("wasteItems");

            // --- Step 9: Store in HttpSession so index.jsp Results tab can also read it
            // ---
            httpSession.setAttribute("lastScore", scorer.score);
            httpSession.setAttribute("lastCo2", co2Calc.totalCO2);
            httpSession.setAttribute("lastItems", items);
            httpSession.setAttribute("lastSessionId", sessionId);

            // --- Step 10: Forward to result.jsp ---
            request.setAttribute("score", scorer.score);
            request.setAttribute("co2", co2Calc.totalCO2);
            request.setAttribute("items", items);
            request.setAttribute("sessionId", sessionId);

            RequestDispatcher rd = request.getRequestDispatcher("result.jsp");
            rd.forward(request, response);

        } catch (ClassNotFoundException e) {
            System.err.println("[CalculateServlet] MySQL driver not found: " + e.getMessage());
            request.setAttribute("error", "Database driver error. Contact admin.");
            request.getRequestDispatcher("index.jsp").forward(request, response);

        } catch (SQLException e) {
            System.err.println("[CalculateServlet] DB error: " + e.getMessage());
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("index.jsp").forward(request, response);

        } catch (InterruptedException e) {
            System.err.println("[CalculateServlet] Thread interrupted: " + e.getMessage());
            Thread.currentThread().interrupt();

        } finally {
            try {
                if (rs != null)
                    rs.close();
                if (psSession != null)
                    psSession.close();
                if (psItem != null)
                    psItem.close();
                if (psUpdate != null)
                    psUpdate.close();
                if (con != null)
                    con.close();
            } catch (SQLException e) {
                System.err.println("[CalculateServlet] Error closing resources: " + e.getMessage());
            }
        }
    }
}