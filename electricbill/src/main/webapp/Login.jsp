<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title> Login & Registration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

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

        .nav-tabs .nav-link.active {
            background-color: rgba(52, 152, 219, 0.6);
            color: #fff;
            border: none;
        }

        .nav-tabs .nav-link {
            color: #eee;
        }

        .btn-primary {
            background-color: #3498db;
            border: none;
        }

        .btn-primary:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>

<div class="glass-card">
    <!-- Tab Navigation -->
    <ul class="nav nav-tabs justify-content-center mb-4" id="authTabs" role="tablist">
        <li class="nav-item" role="presentation">
            <button class="nav-link active" id="login-tab" data-bs-toggle="tab" data-bs-target="#login" type="button" role="tab">Login</button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="register-tab" data-bs-toggle="tab" data-bs-target="#register" type="button" role="tab">Register</button>
        </li>
    </ul>

    <div class="tab-content" id="authTabsContent">
        <!-- Login Form -->
        <div class="tab-pane fade show active" id="login" role="tabpanel">
            <h4 class="text-center mb-3">Login</h4>
            <form action="LoginServlet" method="post">
                <div class="mb-3">
                    <label for="loginConsumerId" class="form-label">Consumer ID</label>
                    <input type="text" class="form-control" id="loginConsumerId" name="consumerId" required placeholder="Enter Consumer ID">
                </div>
                <div class="mb-3">
                    <label for="loginPassword" class="form-label">Password</label>
                    <input type="password" class="form-control" id="loginPassword" name="password" required placeholder="Enter Password">
                </div>
                <div class="d-grid">
                    <button type="submit" value="LoginServlet" class="btn btn-primary">Login</button><br>
                </div>
                <input type="reset" class="btn btn-warning"> <a class="btn btn-outline-danger" href=" <%=application.getContextPath()%>/changePassword.jsp">Forget Password</a>
            </form>
        </div>

        <!-- Register Form -->
        <div class="tab-pane fade" id="register" role="tabpanel">
            <h4 class="text-center mb-3">Register</h4>
            <form action="ResistorServlet" method="post">
                <div class="mb-3">
                    <label for="fullName" class="form-label">Full Name</label>
                    <input type="text" class="form-control" id="fullName" name="fullName" required placeholder="Your Name">
                </div>
                <div class="mb-3">
                    <label for="consumerId" class="form-label">Consumer ID</label>
                    <input type="text" class="form-control" id="consumerId" name="consumerId" required placeholder="Consumer Number">
                </div>
                <div class="mb-3">
                    <label for="connectionType" class="form-label">Connection Type</label>
                    <select class="form-control" id="connectionType" name="connectionType" required>
                        <option value="Residential">Residential</option>
                        <option value="Commercial">Commercial</option>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="email" class="form-label">Email Address</label>
                    <input type="email" class="form-control" id="email" name="email" required placeholder="Email">
                </div>
                <div class="mb-3">
                    <label for="regPassword" class="form-label">Password</label>
                    <input type="password" class="form-control" id="regPassword" name="password" required placeholder="Create Password">
                </div>
                <div class="d-grid">
                    <button type="submit" value="ResistorServlet" class="btn btn-primary">Register</button> 
                </div><br>
                 <input type="reset" class="btn btn-warning"><br>
            </form>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
