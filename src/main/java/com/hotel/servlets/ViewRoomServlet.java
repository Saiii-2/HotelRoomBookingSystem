package com.hotel.servlets;

import com.hotel.utils.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

public class ViewRoomServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<HashMap<String, String>> list = new ArrayList<>();
        String sql = "SELECT * FROM rooms ORDER BY id ASC";
        
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                HashMap<String, String> m = new HashMap<>();
                m.put("id", String.valueOf(rs.getInt("id")));
                m.put("room_number", rs.getString("room_number"));
                m.put("room_type", rs.getString("room_type"));
                m.put("price_per_night", String.valueOf(rs.getDouble("price_per_night")));
                m.put("capacity", String.valueOf(rs.getInt("capacity")));
                m.put("status", rs.getString("status"));
                m.put("description", rs.getString("description"));
                list.add(m);
            }
            
            rs.close();
            ps.close();
            conn.close();
            
            request.setAttribute("rooms", list);
            request.getRequestDispatcher("room_list.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<h1>Error</h1>");
            response.getWriter().println("<p>Database Error: " + e.getMessage() + "</p>");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
