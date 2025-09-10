<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>password Change</title>
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
 <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
 <style>
    :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --light-shade: #ecf0f1;
        }
        body {
            background:linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/72da4720-969c-4d53-8db7-13224afb5c4e.png') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .glass-card {
            background: rgba(255, 250, 255, 0.1);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border-radius: 15px;
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
            padding: 30px;
            width: 100%;
            max-width: 500px;
            color: white;
        }

        .form-control {
            border-radius: 10px;
            background-color: rgba(255, 255, 255, 0.2);
            color: #fff;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .form-control::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }

        .form-control:focus {
            background-color: rgba(255, 255, 255, 0.25);
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="glass-card">

           <form action="changepassword" method="post">
                <a href="<%=application.getContextPath()%>/Login.jsp" style="font-size: 20px">
                    <i class="fas fa-arrow-left mr-2">Back</i>
                </a>
                <div class="mb-3">
                    <label for="loginConsumerId" class="form-label">Consumer ID</label>
                    <input type="text" class="form-control" id="loginConsumerId" name="consumerId" required placeholder="Enter Consumer ID">
                </div>
                <div class="mb-3">
                    <label for="loginPassword" class="form-label">New Password</label>
                    <input type="password" class="form-control" id="loginPassword" name="password1" required placeholder="Enter New Password">
                </div>
                <div class="mb-3">
                    <label for="loginPassword" class="form-label">Conform Password</label>
                    <input type="password" class="form-control" id="loginPassword" name="password2" required placeholder="Enter Conform Password">
                </div>
                <input type="reset" class="btn btn-warning">  <button value="changepassword" class="btn btn-success">Change Password</button>
            </form>

    </div>
</body>
</html>