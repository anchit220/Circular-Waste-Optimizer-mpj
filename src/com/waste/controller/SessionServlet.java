package com.waste.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

public class SessionServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> sessions = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        PreparedStatement psItems = null;
        ResultSet rs = null;
        ResultSet rsItems = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/waste_optimizer", "root", "root");

            ps = con.prepareStatement(
                    "SELECT session_id, session_date, total_items, circularity_score, co2_saved " +
                            "FROM sessions ORDER BY session_date DESC");

            rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> row = new LinkedHashMap<>();
                int sid = rs.getInt("session_id");
                row.put("session_id", sid);
                row.put("session_date", rs.getString("session_date"));
                row.put("total_items", rs.getInt("total_items"));
                row.put("circularity_score", rs.getInt("circularity_score"));
                row.put("co2_saved", rs.getDouble("co2_saved"));

                // fetch waste_items for this session
                List<Map<String, Object>> itemList = new ArrayList<>();
                psItems = con.prepareStatement(
                        "SELECT item_name, category, weight, recommended_action " +
                                "FROM waste_items WHERE session_id = ?");
                psItems.setInt(1, sid);
                rsItems = psItems.executeQuery();
                while (rsItems.next()) {
                    Map<String, Object> item = new LinkedHashMap<>();
                    item.put("item_name", rsItems.getString("item_name"));
                    item.put("category", rsItems.getString("category"));
                    item.put("weight", rsItems.getDouble("weight"));
                    item.put("recommended_action", rsItems.getString("recommended_action"));
                    itemList.add(item);
                }
                rsItems.close();
                psItems.close();

                row.put("items", itemList);
                sessions.add(row);
            }

            request.setAttribute("sessions", sessions);
            RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null)
                    rs.close();
                if (ps != null)
                    ps.close();
                if (con != null)
                    con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}