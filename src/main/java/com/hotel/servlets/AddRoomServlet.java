package com.hotel.servlets;

import com.hotel.utils.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class AddRoomServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String roomNumber = request.getParameter("room_number");
        String roomType = request.getParameter("room_type");
        String pricePerNight = request.getParameter("price_per_night");
        String capacity = request.getParameter("capacity");
        String status = request.getParameter("status");
        String description = request.getParameter("description");

        String sql = "INSERT INTO rooms (room_number, room_type, price_per_night, capacity, status, description) VALUES (?, ?, ?, ?, ?, ?)";
        
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, roomNumber);
            ps.setString(2, roomType);
            ps.setString(3, pricePerNight);
            ps.setString(4, capacity);
            ps.setString(5, status);
            ps.setString(6, description);
            ps.executeUpdate();
            
            ps.close();
            conn.close();
            
            response.sendRedirect("view?msg=added");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view?msg=error");
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        resp.sendRedirect("view");
    }
}
