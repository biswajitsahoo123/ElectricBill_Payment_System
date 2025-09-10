<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
     <%
 if(session.getAttribute("fullName")==null){
	 response.sendRedirect("Login.jsp");
 }%>
    
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bill Payment Details</title>

    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">

    <style>
        body {
            font-family: Arial, sans-serif;
        }
        .container{
         width:500px;
        }
        .card {
            border-radius: 10px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
        }
        .table th {
            background-color: #f8f9fa;
        }
        .btn-primary {
            background-color: #007bff;
            border-radius: 25px;
            padding: 10px 20px;
        }
        .btn-primary:hover {
            background-color: #0056b3;
        }
        .header-icon {
            font-size: 30px;
            color: #007bff;
        }
    </style>
</head>
<body>
    <div class="container mt-5">
        <div class="card p-4">
            <div class="text-center mb-4">
                <i class="fas fa-file-invoice-dollar header-icon"></i>
                <h2 class="mt-2">Bill Payment Details</h2>
                <hr>
            </div>

            <table class="table table-bordered table-hover">
                <tbody>
                    <tr>
                        <th>Consumer ID</th>
                        <td><%= request.getParameter("consumerId") %></td>
                    </tr>
                    <tr>
                        <th>Bill Units</th>
                        <td><%= request.getParameter("billUnits") %></td>
                    </tr>
                    <tr>
                        <th>Bill Amount</th>
                        <td>₹<%= request.getParameter("billAmount") %></td>
                    </tr>
                    <tr>
                        <th>Payment Method</th>
                        <td><%= request.getParameter("paymentMethod") %></td>
                    </tr>
                    <tr>
                        <th>UPI ID</th>
                        <td><%= request.getParameter("upiId") != null && !request.getParameter("upiId").isEmpty() ? request.getParameter("upiId") : "N/A" %></td>
                    </tr>
                </tbody>
            </table>

            <div class="text-center mt-4">
                <a href=" <%=application.getContextPath()%>/homeelectric.jsp" class="btn btn-primary">
                    <i class="fas fa-arrow-left mr-2"></i>Back to Home
                </a>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


