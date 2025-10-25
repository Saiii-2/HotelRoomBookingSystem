<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Room</title>
    <style>
        /* Same styling as add_room.html */
        body { font-family: 'Georgia', serif; background: linear-gradient(135deg, #d4a373 0%, #8b6f47 100%); padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; background: #fff8f0; padding: 40px; border-radius: 15px; box-shadow: 0 15px 50px rgba(139, 111, 71, 0.4); border: 3px solid #d4a373; }
        h1 { color: #8b4513; text-align: center; margin-bottom: 30px; }
        label { font-weight: 600; color: #6b4423; margin-bottom: 8px; display: block; }
        input, select, textarea { width: 100%; padding: 12px; border: 2px solid #d4a373; border-radius: 8px; margin-bottom: 20px; font-family: 'Georgia', serif; }
        button { padding: 14px 30px; background: linear-gradient(135deg, #ffa726, #ff7043); color: white; border: none; border-radius: 30px; cursor: pointer; font-size: 16px; font-weight: 600; }
        button:hover { transform: translateY(-2px); }
    </style>
</head>
<body>
    <div class="container">
        <h1>✏️ Edit Room Details</h1>
        <form action="edit" method="post">
            <input type="hidden" name="id" value="<%= request.getAttribute("id") %>">
            
            <label>Room Number *</label>
            <input type="text" name="room_number" value="<%= request.getAttribute("room_number") %>" required>
            
            <label>Room Type *</label>
            <select name="room_type" required>
                <option value="Single" <%= "Single".equals(request.getAttribute("room_type")) ? "selected" : "" %>>Single</option>
                <option value="Double" <%= "Double".equals(request.getAttribute("room_type")) ? "selected" : "" %>>Double</option>
                <option value="Suite" <%= "Suite".equals(request.getAttribute("room_type")) ? "selected" : "" %>>Suite</option>
                <option value="Deluxe" <%= "Deluxe".equals(request.getAttribute("room_type")) ? "selected" : "" %>>Deluxe</option>
            </select>
            
            <label>Price Per Night (₹) *</label>
            <input type="number" name="price_per_night" value="<%= request.getAttribute("price_per_night") %>" step="0.01" required>
            
            <label>Capacity *</label>
            <input type="number" name="capacity" value="<%= request.getAttribute("capacity") %>" min="1" required>
            
            <label>Status *</label>
            <select name="status" required>
                <option value="Available" <%= "Available".equals(request.getAttribute("status")) ? "selected" : "" %>>Available</option>
                <option value="Occupied" <%= "Occupied".equals(request.getAttribute("status")) ? "selected" : "" %>>Occupied</option>
                <option value="Maintenance" <%= "Maintenance".equals(request.getAttribute("status")) ? "selected" : "" %>>Maintenance</option>
            </select>
            
            <label>Description *</label>
            <textarea name="description" rows="4" required><%= request.getAttribute("description") %></textarea>
            
            <button type="submit">💾 Update Room</button>
            <button type="button" onclick="window.location.href='view'" style="background: linear-gradient(135deg, #8b4513, #6b3410); margin-left: 10px;">❌ Cancel</button>
        </form>
    </div>
</body>
</html>
