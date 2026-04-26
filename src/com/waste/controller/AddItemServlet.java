package com.waste.controller;

import javax.servlet.*;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.waste.exception.InvalidWasteException;
import com.waste.model.WasteItem;
import com.waste.service.RecommendationService;

public class AddItemServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get existing list from session, or create new one
        @SuppressWarnings("unchecked")
        List<WasteItem> items = (List<WasteItem>) session.getAttribute("wasteItems");
        if (items == null) {
            items = new ArrayList<>();
        }

        // Read form fields
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String weightStr = request.getParameter("weight");

        try {
            // Validate weight is a valid number
            if (weightStr == null || weightStr.trim().isEmpty()) {
                throw new InvalidWasteException("Weight field is required.");
            }

            double weight = Double.parseDouble(weightStr);

            // Create waste item using factory (also validates inputs)
            WasteItem item = RecommendationService.getWaste(category, name, weight);
            items.add(item);

            // Save updated list back to session
            session.setAttribute("wasteItems", items);

            // Redirect back to index with success message
            response.sendRedirect(request.getContextPath() + "/index.jsp?msg=added");

        } catch (NumberFormatException e) {
            // Weight was not a valid number
            request.setAttribute("error", "Invalid weight value. Please enter a number.");
            RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
            rd.forward(request, response);

        } catch (InvalidWasteException e) {
            // Custom exception from RecommendationService
            request.setAttribute("error", e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
            rd.forward(request, response);
        }
    }

    // Clear the current session's item list
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if ("clear".equals(request.getParameter("action"))) {
            request.getSession().removeAttribute("wasteItems");
        }
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}