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
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <title>Bill Payment Form</title>
    <style type="text/css">
       .container {
	width: 500px;
	height: auto;
	align-items: center;
	color: white;
	background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(10px);
    -webkit-backdrop-filter: blur(10px);
    border-radius: 10px;
    border: 1px solid rgba(255, 255, 255, 0.2);
    box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
    padding: 25px;
    transition: all 0.3s ease;
	
}   
h2{
color: green;
} 
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), 
                        url('https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/72da4720-969c-4d53-8db7-13224afb5c4e.png');
            background-size: cover;
            background-attachment: fixed;
            background-position: center;
}
.form-control {
            background-color: rgba(255, 255, 255, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.4);
            color: white;
        }
        
        .form-control::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }
        
        .form-control:focus {
            background-color: rgba(255, 255, 255, 0.3);
            color: white;
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 0.25rem rgba(52, 152, 219, 0.25);
        }
        option{
          color: blue;
          cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="container mt-5">
        <h2>Bill Payment Form</h2>
        <form id="billPaymentForm" action="BillPaymentServlet" method="post">
            <div class="form-group">
                <label for="consumerId">Consumer ID</label>
                <input type="text" class="form-control" id="consumerId" name="consumerId" placeholder="Consumer Id" required>
            </div>
            <div class="form-group">
                <label for="billUnits">Bill Units</label>
                <input type="number" class="form-control" id="billUnits" name="billUnits" placeholder="Bill Unit" required>
            </div>
            <div class="form-group">
                <label for="billAmount">Bill Amount</label>
                <input type="number" id="billAmount" name="billAmount" placeholder="0.0" readonly>
            </div>
            <div class="form-group">
                <label for="paymentMethod">Payment Method</label>
                <select class="form-control" id="paymentMethod" name="paymentMethod" onchange="togglePaymentOptions()">
                    <option value="" disabled selected>Select Payment Method</option>
                    <option value="upi">UPI</option>
                    <option value="scanner">Scanner</option>
                </select>
            </div>
            
         <div id="upiSection" style="display:none;">
          <h5>Choose UPI Method</h5>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="upiOption" id="gpay" name="gpay" value="gpay">
            <label class="form-check-label" for="gpay">Google Pay</label>
          </div>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="upiOption" id="phonepe" name="phonepe" value="phonepe">
            <label class="form-check-label" for="phonepe">PhonePe</label>
          </div>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="upiOption" id="paytm"  name="paytm"  value="paytm">
            <label class="form-check-label" for="paytm">Paytm</label>
          </div>
          
          <div class="form-group mt-3">
              <label for="upiId" class="form-label fw-bold">UPI ID (Optional)</label>
              <input type="text" class="form-control" id="upiId" name="upiId" placeholder="yourname@upi">
              <small class="text-muted">e.g., username@ybl, username@okbiz</small>
        </div>
        </div>
        
        <div id="scannerSection" style="display:none;" class="mt-4">
          <h5>Scan QR Code</h5>
          <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/9c74e761-4fa3-4121-aa59-012aa8e04a1a.png" class="img-thumbnail" alt="QR Code">
          <div class="camera-scanner">
              <div class="text-center">
                  <i class="bi bi-camera-video-fill fs-1 mb-2"></i>
                  <p>Camera access required for scanning</p>
                   <button class="btn btn-outline-light">
                   <i class="bi bi-camera me-2"></i>Start Camera
                   </button>
              </div>
           </div>
           
        </div>
            
            <button type="submit" value="BillPaymentServlet" class="btn btn-primary">Pay Bill</button> <input type="reset" class="btn btn-success">  <a class="btn btn-warning" href="<%=application.getContextPath()%>/homeelectric.jsp">Back To Home</a>
        </form>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script>
        const calculateBill = (units) => {
            let amount = 0;
            if(units<=50){
            	amount=units*8;
            }
            else if (units <= 100) {
                amount = units * 10;
            } else if (units <= 200) {
                amount = (100 * 10) + ((units - 100) * 15);
            } else {
                amount = (100 * 10) + (100 * 15) + ((units - 200) * 20);
            }
            return amount;
        };

        $(document).ready(function() {
            $('#billUnits').on('input', function() {
                const units = $(this).val();
                const amount = calculateBill(units);
                $('#billAmount').val(amount);
            });

        });
        function togglePaymentOptions() {
            var method = document.getElementById("paymentMethod").value;
            document.getElementById("scannerSection").style.display = method === "scanner" ? "block" : "none";
            document.getElementById("upiSection").style.display = method === "upi" ? "block" : "none";
          }
    </script>
</body>
</html>
    