<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Profile</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #e9ecef; }
        .profile-card {
            max-width: 600px;
            margin: 50px auto;
            background: white;
            border-top: 5px solid #007bff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .header { background-color: #f8f9fa; padding: 20px; text-align: center; border-bottom: 1px solid #eee; }
        .header h1 { margin: 0; color: #333; }
        .header p { color: #666; margin-top: 5px; }
        .content { padding: 30px; }
        .info-row { display: flex; margin-bottom: 15px; border-bottom: 1px solid #f1f1f1; padding-bottom: 10px; }
        .label { font-weight: bold; width: 150px; color: #555; }
        .value { flex: 1; color: #333; }
        .footer { background-color: #333; color: white; text-align: center; padding: 10px; font-size: 12px; }
    </style>
</head>
<body>

    <div class="profile-card">
        <div class="header">
            <h1><%= request.getAttribute("rName") %></h1>
            <p>Student Profile</p>
        </div>

        <div class="content">
            <div class="info-row">
                <span class="label">Student ID:</span>
                <span class="value"><%= request.getAttribute("rId") %></span>
            </div>
            <div class="info-row">
                <span class="label">Program:</span>
                <span class="value"><%= request.getAttribute("rProgram") %></span>
            </div>
            <div class="info-row">
                <span class="label">Email:</span>
                <span class="value"><%= request.getAttribute("rEmail") %></span>
            </div>
            <div class="info-row">
                <span class="label">Hobbies:</span>
                <span class="value"><%= request.getAttribute("rHobbies") %></span>
            </div>
            <div class="info-row">
                <span class="label">About Me:</span>
                <span class="value"><%= request.getAttribute("rIntro") %></span>
            </div>
        </div>

        <div class="footer">
            Generated on: <%= new java.util.Date() %>
        </div>
    </div>

</body>
</html>