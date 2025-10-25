package com.hotel.servlets;

import com.hotel.utils.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class DeleteRoomServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        
        if (id == null || id.trim().isEmpty()) {
            response.sendRedirect("view?msg=error");
            return;
        }
        
        String sql = "DELETE FROM rooms WHERE id = ?";
        
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(id));
            
            int rows = ps.executeUpdate();
            
            ps.close();
            conn.close();
            
            if (rows > 0) {
                response.sendRedirect("view?msg=deleted");
            } else {
                response.sendRedirect("view?msg=notfound");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view?msg=error");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
