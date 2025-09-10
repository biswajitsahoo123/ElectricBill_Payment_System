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
    <title>ElectriPay - Online Electricity Bill System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --light-shade: #ecf0f1;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), 
                        url('https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/72da4720-969c-4d53-8db7-13224afb5c4e.png');
            background-size: cover;
            background-attachment: fixed;
            background-position: center;
            color: #fff;
            min-height: 100vh;
        }
        
        .glass-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border-radius: 10px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
            padding: 25px;
            transition: all 0.3s ease;
        }
        
        .glass-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 40px 0 rgba(31, 38, 135, 0.5);
        }
        
        .btn-primary {
            background-color: var(--secondary-color);
            border: none;
            padding: 10px 25px;
            font-weight: 600;
        }
        
        .btn-primary:hover {
            background-color: #2980b9;
        }
        
        .nav-link {
            color: white;
            font-weight: 500;
            margin: 0 10px;
        }
        
        .nav-link:hover, .nav-link.active {
            color: var(--secondary-color);
        }
        
        .feature-icon {
            font-size: 2.5rem;
            color: var(--secondary-color);
            margin-bottom: 15px;
        }
        
        .bill-card {
            background-color: rgba(255, 255, 255, 0.9);
            color: var(--primary-color);
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
        }
        
        .highlight-text {
            color: var(--secondary-color);
            font-weight: bold;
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
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark py-3">
        <div class="container">
            <a class="navbar-brand fs-3 fw-bold" href="#">
                <i class="fas fa-bolt me-2"></i>ElectriPay
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="#home">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#services">Services</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#contact">Contact</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="Logout">Logout</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="Logout"><%=session.getAttribute("fullName") %></a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <section id="home" class="py-5">
        <div class="container py-5">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <div class="glass-card">
                        <h1 class="display-4 fw-bold mb-4">Easy & Secure Electricity Bill Payments</h1>
                        <p class="lead mb-4">Pay your electricity bills online in minutes with our secure platform. No queues, no hassle - just instant payments.</p>
                        <div class="d-flex gap-3">
                            <a href="<%=application.getContextPath()%>/paybill.jsp" class="btn btn-primary btn-lg">Pay Bill Now</a>
                            <a href="#services" class="btn btn-outline-light btn-lg">Learn More</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="services" class="py-5">
        <div class="container py-5">
            <div class="text-center mb-5">
                <h2 class="fw-bold">Our Services</h2>
                <p class="lead">Everything you need for convenient electricity bill management</p>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="glass-card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-money-bill-wave"></i>
                        </div>
                        <h4>Secure Payments</h4>
                        <p>Multiple payment options with bank-level security for all your transactions.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h4>Usage Analytics</h4>
                        <p>Track your electricity consumption patterns with detailed graphs and insights.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-bell"></i>
                        </div>
                        <h4>Smart Alerts</h4>
                        <p>Get notified about bill due dates, payment confirmations, and unusual usage.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-history"></i>
                        </div>
                        <h4>Payment History</h4>
                        <p>Access your complete payment history and download receipts anytime.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-hand-holding-usd"></i>
                        </div>
                        <h4>Auto Pay</h4>
                        <p>Setup automatic payments and never miss a due date again.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card h-100 text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-headset"></i>
                        </div>
                        <h4>24/7 Support</h4>
                        <p>Our customer support team is always ready to assist you.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="py-5">
        <div class="container py-5">
            <div class="row">
                <div class="col-lg-6 mb-4 mb-lg-0">
                    <div class="glass-card h-100">
                        <h2 class="mb-4">Contact Us</h2>
                        <form id="contactForm" action="ContactFormServlet" method="post">
                            <div class="mb-3">
                                <label for="name" class="form-label">Full Name</label>
                                <input type="text" class="form-control" id="name" name="name" required>
                            </div>
                            <div class="mb-3">
                                <label for="email" class="form-label">Email Address</label>
                                <input type="email" class="form-control" id="email" name="email" required>
                            </div>
                            <div class="mb-3">
                                <label for="subject" class="form-label">Subject</label>
                                <input type="text" class="form-control" id="subject" name="subject" required>
                            </div>
                            <div class="mb-3">
                                <label for="message" class="form-label">Message</label>
                                <textarea class="form-control" id="message" name="message" rows="4" required></textarea>
                            </div>
                            <button type="submit" value="ContactFormServlet" class="btn btn-primary">Send Message</button>
                        </form>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="glass-card h-100">
                        <h2 class="mb-4">Customer Support</h2>
                        <div class="mb-4">
                            <h5 class="mb-3"><i class="fas fa-phone-alt me-2"></i>Phone Support</h5>
                            <p class="ms-4">Toll-Free: <span class="highlight-text">1800 123 1111</span></p>
                            <p class="ms-4">24/7 Helpline: <span class="highlight-text">+91 8984934231</span></p>
                        </div>
                        <div class="mb-4">
                            <h5 class="mb-3"><i class="fas fa-envelope me-2"></i>Email Support</h5>
                            <p class="ms-4">General Inquiries: <span class="highlight-text">support@electripay.com</span></p>
                            <p class="ms-4">Billing Issues: <span class="highlight-text">billing@electripay.com</span></p>
                        </div>
                        <div class="mb-4">
                            <h5 class="mb-3"><i class="fas fa-map-marker-alt me-2"></i>Office Address</h5>
                            <p class="ms-4">ElectriPay Solutions Pvt. Ltd.</p>
                            <p class="ms-4">oldtown,mulapaida</p>
                            <p class="ms-4">bhubaneswar, odisha - 754001</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="py-4">
        <div class="container">
            <div class="row">
                <div class="col-md-4 mb-3 mb-md-0">
                    <h5 class="mb-3"><i class="fas fa-bolt me-2"></i>ElectriPay</h5>
                    <p>Making electricity bill payments simple, secure and convenient since 2023.</p>
                    <div class="social-icons">
                        <a href="#" class="text-white me-2"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="text-white me-2"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-white me-2"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="text-white"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
                <div class="col-md-2 mb-3 mb-md-0">
                    <h5 class="mb-3">Quick Links</h5>
                    <ul class="list-unstyled">
                        <li class="mb-2"><a href="#home" class="text-white">Home</a></li>
                        <li class="mb-2"><a href="#services" class="text-white">Services</a></li>
                        <li class="mb-2"><a href="Login.jsp" class="text-white">Pay Bill</a></li>
                        <li class="mb-2"><a href="#contact" class="text-white">Contact</a></li>
                    </ul>
                </div>
                <div class="col-md-3 mb-3 mb-md-0">
                    <h5 class="mb-3">Legal</h5>
                    <ul class="list-unstyled">
                        <li class="mb-2"><a href="#" class="text-white">Terms of Service</a></li>
                        <li class="mb-2"><a href="#" class="text-white">Privacy Policy</a></li>
                        <li class="mb-2"><a href="#" class="text-white">Refund Policy</a></li>
                        <li class="mb-2"><a href="#" class="text-white">Complaint Resolution</a></li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h5 class="mb-3">Newsletter</h5>
                    <p>Subscribe to get updates on new features and offers.</p>
                    <form action="suscribeServlet" method="post">
                      <div class="input-group mb-3">
                         <input type="email" id="email" name="email" class="form-control" placeholder="Your email" required>
                         <button value="suscribeServlet" class="btn btn-primary" type="submit">Subscribe</button>
                      </div>
                   </form>
                </div>
            </div>
            <hr class="my-4">
            <div class="text-center">
                <p class="mb-0"> 2025 ElectriPay. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

    