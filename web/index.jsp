<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Create Your Profile</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f4f9; }
        .container { width: 50%; margin: 50px auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 15px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; color: #555; }
        input[type="text"], input[type="email"], select, textarea { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        input[type="submit"] { width: 100%; background-color: #28a745; color: white; padding: 12px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
        input[type="submit"]:hover { background-color: #218838; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Student Profile Builder</h2>
        <form action="ProfileServlet" method="post">
            <div class="form-group">
                <label>Full Name:</label>
                <input type="text" name="fullName" required>
            </div>
            
            <div class="form-group">
                <label>Student ID:</label>
                <input type="text" name="studentId" required>
            </div>

            <div class="form-group">
                <label>Program Code:</label>
                <select name="program">
                    <option value="CS240">CS240 - Bachelor of Information Technology</option>
                    <option value="CS230">CS230 - Bachelor of Computer Science</option>
                    <option value="CS110">CS110 - Diploma in Computer Science</option>
                </select>
            </div>

            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" required>
            </div>

            <div class="form-group">
                <label>Hobbies:</label>
                <input type="checkbox" name="hobbies" value="Coding"> Coding
                <input type="checkbox" name="hobbies" value="Reading"> Reading
                <input type="checkbox" name="hobbies" value="Gaming"> Gaming
                <input type="checkbox" name="hobbies" value="Traveling"> Traveling
            </div>

            <div class="form-group">
                <label>Self Introduction:</label>
                <textarea name="intro" rows="4"></textarea>
            </div>

            <input type="submit" value="Generate Profile">
        </form>
    </div>
</body>
</html>