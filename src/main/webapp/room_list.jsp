<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hotel Room Management</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Georgia', 'Times New Roman', serif;
            background: linear-gradient(135deg, #d4a373 0%, #8b6f47 100%);
            padding: 20px;
            min-height: 100vh;
        }
        
        .container {
            max-width: 1500px;
            margin: 0 auto;
            background: linear-gradient(to bottom, #fff8f0, #ffffff);
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 15px 50px rgba(139, 111, 71, 0.4);
            border: 3px solid #d4a373;
        }
        
        h1 {
            color: #8b4513;
            margin-bottom: 25px;
            text-align: center;
            font-size: 2.8em;
            font-family: 'Georgia', serif;
            text-shadow: 2px 2px 4px rgba(139, 69, 19, 0.2);
            letter-spacing: 2px;
        }
        
        h1::before {
            content: "🏨 ";
        }
        
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 20px;
            background: linear-gradient(135deg, #8b6f47, #6b4423);
            padding: 25px;
            border-radius: 12px;
            box-shadow: inset 0 2px 10px rgba(0,0,0,0.2);
        }
        
        .search-container {
            flex: 1;
            max-width: 450px;
            position: relative;
        }
        
        .search-box {
            width: 100%;
            padding: 15px 50px 15px 25px;
            border: 3px solid #d4a373;
            border-radius: 30px;
            font-size: 15px;
            transition: all 0.3s;
            background: #fff;
            font-family: 'Georgia', serif;
            box-shadow: 0 4px 15px rgba(212, 163, 115, 0.3);
        }
        
        .search-box:focus {
            outline: none;
            border-color: #cd853f;
            box-shadow: 0 6px 25px rgba(205, 133, 63, 0.5);
            transform: translateY(-2px);
        }
        
        .search-icon {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #8b4513;
            font-size: 22px;
        }
        
        .controls {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .btn {
            display: inline-block;
            padding: 14px 30px;
            text-decoration: none;
            border-radius: 30px;
            font-size: 16px;
            cursor: pointer;
            border: none;
            transition: all 0.4s;
            font-weight: 600;
            font-family: 'Georgia', serif;
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .btn-add {
            background: linear-gradient(135deg, #ff8c42, #ff6b35);
            color: white;
            border: 2px solid #ff6b35;
        }
        
        .btn-add:hover {
            transform: translateY(-4px) scale(1.05);
            box-shadow: 0 8px 30px rgba(255, 107, 53, 0.5);
            background: linear-gradient(135deg, #ff6b35, #ff4500);
        }
        
        .room-count {
            color: #fff;
            font-size: 16px;
            font-weight: 700;
            background: rgba(255, 255, 255, 0.25);
            padding: 12px 25px;
            border-radius: 25px;
            border: 2px solid rgba(255, 255, 255, 0.4);
            backdrop-filter: blur(10px);
        }
        
        .message {
            padding: 18px 30px;
            border-radius: 10px;
            margin-bottom: 25px;
            font-weight: 600;
            text-align: center;
            border-left: 6px solid;
            animation: slideDown 0.5s ease-out;
            font-family: 'Georgia', serif;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .success {
            background-color: #d4edda;
            color: #155724;
            border-color: #28a745;
        }
        
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border-color: #dc3545;
        }
        
        .warning {
            background-color: #fff3cd;
            color: #856404;
            border-color: #ffc107;
        }
        
        .table-wrapper {
            overflow-x: auto;
            margin-top: 25px;
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(139, 111, 71, 0.2);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
        }
        
        th, td {
            padding: 18px;
            text-align: center;
            vertical-align: middle;
            font-family: 'Georgia', serif;
        }
        
        th {
            background: linear-gradient(135deg, #8b4513, #6b3410);
            color: #fff;
            font-weight: 700;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 1.5px;
            border-right: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        th:last-child {
            border-right: none;
        }
        
        td {
            border-bottom: 2px solid #f5f5f0;
            color: #5d4e37;
            font-size: 14px;
        }
        
        tbody tr {
            transition: all 0.3s;
            background: linear-gradient(to right, #fff, #fffaf5);
        }
        
        tbody tr:nth-child(even) {
            background: linear-gradient(to right, #fff8f0, #fff);
        }
        
        tbody tr:hover {
            background: linear-gradient(135deg, rgba(212, 163, 115, 0.15), rgba(205, 133, 63, 0.15));
            transform: scale(1.01);
            box-shadow: 0 6px 20px rgba(139, 111, 71, 0.15);
        }
        
        .status-badge {
            padding: 6px 15px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .status-available {
            background: #d4edda;
            color: #155724;
            border: 2px solid #28a745;
        }
        
        .status-occupied {
            background: #f8d7da;
            color: #721c24;
            border: 2px solid #dc3545;
        }
        
        .status-maintenance {
            background: #fff3cd;
            color: #856404;
            border: 2px solid #ffc107;
        }
        
        .room-type-badge {
            padding: 5px 12px;
            border-radius: 15px;
            font-weight: 600;
            font-size: 12px;
        }
        
        .type-single {
            background: #e3f2fd;
            color: #1565c0;
        }
        
        .type-double {
            background: #f3e5f5;
            color: #6a1b9a;
        }
        
        .type-suite {
            background: #fff3e0;
            color: #e65100;
        }
        
        .type-deluxe {
            background: #fce4ec;
            color: #c2185b;
        }
        
        .action-buttons {
            display: flex;
            flex-direction: row;
            gap: 10px;
            align-items: center;
            justify-content: center;
        }
        
        .action-link {
            text-decoration: none;
            padding: 9px 20px;
            border-radius: 25px;
            font-size: 13px;
            display: inline-block;
            min-width: 80px;
            text-align: center;
            font-weight: 700;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            font-family: 'Georgia', serif;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .btn-edit {
            background: linear-gradient(135deg, #ffa726, #ff7043);
            color: white;
            border: 2px solid #ff7043;
        }
        
        .btn-edit:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(255, 112, 67, 0.5);
            background: linear-gradient(135deg, #ff7043, #ff5722);
        }
        
        .btn-delete {
            background: linear-gradient(135deg, #8b4513, #6b3410);
            color: white;
            border: 2px solid #6b3410;
        }
        
        .btn-delete:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(107, 52, 16, 0.5);
            background: linear-gradient(135deg, #6b3410, #4a2410);
        }
        
        .no-records {
            padding: 60px;
            text-align: center;
            color: #999;
            font-size: 20px;
            font-style: italic;
            font-family: 'Georgia', serif;
        }
        
        .no-results {
            display: none;
            padding: 60px;
            text-align: center;
            color: #999;
            font-size: 20px;
        }
        
        @media screen and (max-width: 768px) {
            body {
                padding: 10px;
            }
            
            .header-section {
                flex-direction: column;
                padding: 15px;
            }
            
            .search-container {
                max-width: 100%;
            }
            
            table {
                font-size: 11px;
            }
            
            th, td {
                padding: 10px;
            }
            
            .action-link {
                padding: 6px 12px;
                font-size: 11px;
                min-width: 65px;
            }
            
            .action-buttons {
                flex-direction: column;
                gap: 6px;
            }
            
            h1 {
                font-size: 2em;
            }
        }
    </style>
    <script>
        function confirmDelete(roomNumber) {
            return confirm('Are you sure you want to delete Room ' + roomNumber + '?');
        }
        
        function searchTable() {
            const input = document.getElementById('searchInput');
            const filter = input.value.toLowerCase();
            const table = document.getElementById('roomTable');
            const tbody = table.getElementsByTagName('tbody')[0];
            const tr = tbody.getElementsByTagName('tr');
            let visibleCount = 0;
            
            for (let i = 0; i < tr.length; i++) {
                if (tr[i].classList.contains('no-records-row')) {
                    continue;
                }
                
                const td = tr[i].getElementsByTagName('td');
                let found = false;
                
                for (let j = 0; j < td.length - 1; j++) {
                    const txtValue = td[j].textContent || td[j].innerText;
                    if (txtValue.toLowerCase().indexOf(filter) > -1) {
                        found = true;
                        break;
                    }
                }
                
                if (found) {
                    tr[i].style.display = '';
                    visibleCount++;
                } else {
                    tr[i].style.display = 'none';
                }
            }
            
            const noResults = document.getElementById('noResults');
            if (visibleCount === 0 && filter !== '') {
                noResults.style.display = 'table-row';
            } else {
                noResults.style.display = 'none';
            }
            
            document.getElementById('visibleCount').textContent = visibleCount;
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Luxury Hotel Room Management</h1>
        
        <%
            String msg = request.getParameter("msg");
            if ("added".equals(msg)) {
        %>
            <div class="message success">✓ Room added successfully!</div>
        <%
            } else if ("updated".equals(msg)) {
        %>
            <div class="message success">✓ Room updated successfully!</div>
        <%
            } else if ("deleted".equals(msg)) {
        %>
            <div class="message success">✓ Room deleted successfully!</div>
        <%
            } else if ("notfound".equals(msg)) {
        %>
            <div class="message warning">⚠ Room not found!</div>
        <%
            } else if ("error".equals(msg)) {
        %>
            <div class="message error">✗ Error occurred. Please try again.</div>
        <%
            }
        %>
        
        <div class="header-section">
            <div class="search-container">
                <input type="text" 
                       id="searchInput" 
                       class="search-box" 
                       onkeyup="searchTable()" 
                       placeholder="🔍 Search by Room Number, Type, Status...">
                <span class="search-icon">🔍</span>
            </div>
            
            <div class="controls">
                <a href="add_room.html" class="btn btn-add">➕ Add New Room</a>
                <%
                    List<HashMap<String, String>> rooms = (List<HashMap<String, String>>)request.getAttribute("rooms");
                    int roomCount = (rooms != null) ? rooms.size() : 0;
                %>
                <div class="room-count">
                    Showing: <span id="visibleCount"><%= roomCount %></span> / <%= roomCount %> Rooms
                </div>
            </div>
        </div>
        
        <div class="table-wrapper">
            <table id="roomTable">
                <thead>
                    <tr>
                        <th>Room Number</th>
                        <th>Room Type</th>
                        <th>Price/Night</th>
                        <th>Capacity</th>
                        <th>Status</th>
                        <th>Description</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    if (rooms != null && !rooms.isEmpty()) {
                        for (HashMap<String, String> room : rooms) {
                            String roomType = room.get("room_type");
                            String status = room.get("status");
                            String typeClass = "";
                            String statusClass = "";
                            
                            if ("Single".equals(roomType)) typeClass = "type-single";
                            else if ("Double".equals(roomType)) typeClass = "type-double";
                            else if ("Suite".equals(roomType)) typeClass = "type-suite";
                            else if ("Deluxe".equals(roomType)) typeClass = "type-deluxe";
                            
                            if ("Available".equals(status)) statusClass = "status-available";
                            else if ("Occupied".equals(status)) statusClass = "status-occupied";
                            else if ("Maintenance".equals(status)) statusClass = "status-maintenance";
                    %>
                    <tr>
                        <td><strong><%= room.get("room_number") %></strong></td>
                        <td><span class="room-type-badge <%= typeClass %>"><%= room.get("room_type") %></span></td>
                        <td><strong>₹<%= room.get("price_per_night") %></strong></td>
                        <td><%= room.get("capacity") %> Guests</td>
                        <td><span class="status-badge <%= statusClass %>"><%= room.get("status") %></span></td>
                        <td><%= room.get("description") %></td>
                        <td>
                            <div class="action-buttons">
                                <a href="edit?id=<%= room.get("id") %>" class="action-link btn-edit">✏️ Edit</a>
                                <a href="delete?id=<%= room.get("id") %>" 
                                   class="action-link btn-delete" 
                                   onclick="return confirmDelete('<%= room.get("room_number") %>')">🗑️ Delete</a>
                            </div>
                        </td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr class="no-records-row">
                        <td colspan="7" class="no-records">
                            🏨 No rooms available. Click "Add New Room" to add your first room!
                        </td>
                    </tr>
                    <%
                    }
                    %>
                    <tr id="noResults" class="no-results">
                        <td colspan="7" class="no-records">
                            🔍 No rooms match your search criteria. Try different keywords.
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
