package com.wasteapp;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.util.List;

@WebServlet("/waste")
public class WasteManager extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("getBins".equals(action)) {
            List<WasteBin> bins = Database.getAllBins();
            request.setAttribute("bins", bins);
            RequestDispatcher dispatcher = request.getRequestDispatcher("bins.jsp");
            dispatcher.forward(request, response);
        } else {
            List<WasteBin> bins = Database.getAllBins();
            request.setAttribute("bins", bins);
            RequestDispatcher dispatcher = request.getRequestDispatcher("dashboard.jsp");
            dispatcher.forward(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("updateLevel".equals(action)) {
            int binId = Integer.parseInt(request.getParameter("binId"));
            double newLevel = Double.parseDouble(request.getParameter("newLevel"));
            
            boolean success = Database.updateBinLevel(binId, newLevel);
            
            response.setContentType("application/json");
            PrintWriter out = response.getWriter();
            out.print("{\"success\": " + success + "}");
            out.flush();
        }
    }
}
