package com.hotel.servlets;

import com.hotel.utils.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class EditRoomServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        
        if (id == null || id.trim().isEmpty()) {
            response.sendRedirect("view?msg=error");
            return;
        }
        
        String sql = "SELECT * FROM rooms WHERE id = ?";
        
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(id));
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                request.setAttribute("id", rs.getInt("id"));
                request.setAttribute("room_number", rs.getString("room_number"));
                request.setAttribute("room_type", rs.getString("room_type"));
                request.setAttribute("price_per_night", rs.getDouble("price_per_night"));
                request.setAttribute("capacity", rs.getInt("capacity"));
                request.setAttribute("status", rs.getString("status"));
                request.setAttribute("description", rs.getString("description"));
                
                request.getRequestDispatcher("edit_room.jsp").forward(request, response);
            } else {
                response.sendRedirect("view?msg=notfound");
            }
            
            rs.close();
            ps.close();
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view?msg=error");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        String roomNumber = request.getParameter("room_number");
        String roomType = request.getParameter("room_type");
        String pricePerNight = request.getParameter("price_per_night");
        String capacity = request.getParameter("capacity");
        String status = request.getParameter("status");
        String description = request.getParameter("description");
        
        String sql = "UPDATE rooms SET room_number=?, room_type=?, price_per_night=?, capacity=?, status=?, description=? WHERE id=?";
        
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, roomNumber);
            ps.setString(2, roomType);
            ps.setString(3, pricePerNight);
            ps.setString(4, capacity);
            ps.setString(5, status);
            ps.setString(6, description);
            ps.setInt(7, Integer.parseInt(id));
            
            int rows = ps.executeUpdate();
            
            ps.close();
            conn.close();
            
            if (rows > 0) {
                response.sendRedirect("view?msg=updated");
            } else {
                response.sendRedirect("view?msg=error");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view?msg=error");
        }
    }
}
