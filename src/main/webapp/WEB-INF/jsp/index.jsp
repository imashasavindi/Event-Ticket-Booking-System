<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Ticket Booking System</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .hero-section {
            background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('https://source.unsplash.com/1600x900/?concert,event') center/cover no-repeat;
            height: 80vh;
            color: white;
            display: flex;
            align-items: center;
        }

        .feature-icon {
            font-size: 3rem;
            color: #6610f2;
            margin-bottom: 1rem;
        }

        .event-card {
            transition: transform 0.3s;
            border: none;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .event-card:hover {
            transform: translateY(-10px);
        }

        .event-img {
            height: 200px;
            object-fit: cover;
        }

        .btn-main {
            background-color: #6610f2;
            border-color: #6610f2;
            color: white;
            padding: 10px 25px;
        }

        .btn-main:hover {
            background-color: #520dc2;
            border-color: #520dc2;
            color: white;
        }

        .btn-outline-main {
            border-color: #6610f2;
            color: #6610f2;
            padding: 10px 25px;
        }

        .btn-outline-main:hover {
            background-color: #6610f2;
            color: white;
        }

        .navbar {
            background-color: #3a0ca3;
        }

        .footer {
            background-color: #1a1a1a;
            color: white;
        }
    </style>
</head>
<body>
<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="fas fa-ticket-alt me-2"></i>EventTickets
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/event/list">Events</a>
                </li>
                <c:choose>
                    <c:when test="${empty sessionScope.user}">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/user/login">Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/user/register">Register</a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/booking/history">My Bookings</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/user/profile">Profile</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/user/logout">Logout</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero-section">
    <div class="container text-center">
        <h1 class="display-3 fw-bold mb-4">Book Your Next Amazing Experience</h1>
        <p class="lead mb-5">Find and book tickets to the best concerts, festivals, sports events, and more.</p>
        <div>
            <a href="${pageContext.request.contextPath}/event/list" class="btn btn-main btn-lg me-3">Explore Events</a>
            <a href="${pageContext.request.contextPath}/user/register" class="btn btn-outline-light btn-lg">Sign Up Now</a>
        </div>
    </div>
</section>

<!-- Features Section -->
<section class="py-5">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Why Choose Us?</h2>
            <p class="lead text-muted">The easiest way to book your event tickets</p>
        </div>

        <div class="row g-4">
            <div class="col-md-4 text-center">
                <div class="feature-icon">
                    <i class="fas fa-ticket-alt"></i>
                </div>
                <h4>Easy Booking</h4>
                <p class="text-muted">Book your tickets in just a few clicks with our simple and intuitive interface.</p>
            </div>
            <div class="col-md-4 text-center">
                <div class="feature-icon">
                    <i class="fas fa-shield-alt"></i>
                </div>
                <h4>Secure Payments</h4>
                <p class="text-muted">Your payment information is always secure with our trusted payment systems.</p>
            </div>
            <div class="col-md-4 text-center">
                <div class="feature-icon">
                    <i class="fas fa-headset"></i>
                </div>
                <h4>24/7 Support</h4>
                <p class="text-muted">Our customer support team is always ready to help with any questions or issues.</p>
            </div>
        </div>
    </div>
</section>

<!-- Featured Events Section -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Featured Events</h2>
            <p class="lead text-muted">Check out these popular upcoming events</p>
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card event-card h-100">
                    <img src="https://source.unsplash.com/random/300x200/?concert" class="card-img-top event-img" alt="Concert">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="badge bg-primary">Music</span>
                            <small class="text-muted">Jun 15, 2025</small>
                        </div>
                        <h5 class="card-title">Summer Music Festival</h5>
                        <p class="card-text">Join us for an unforgettable day of music with top artists performing live!</p>
                    </div>
                    <div class="card-footer bg-white border-0">
                        <a href="${pageContext.request.contextPath}/event/list" class="btn btn-outline-main w-100">View Details</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card event-card h-100">
                    <img src="https://source.unsplash.com/random/300x200/?sport" class="card-img-top event-img" alt="Sport">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="badge bg-success">Sports</span>
                            <small class="text-muted">Jul 10, 2025</small>
                        </div>
                        <h5 class="card-title">Championship Finals</h5>
                        <p class="card-text">Witness the ultimate showdown as the best teams compete for the championship.</p>
                    </div>
                    <div class="card-footer bg-white border-0">
                        <a href="${pageContext.request.contextPath}/event/list" class="btn btn-outline-main w-100">View Details</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card event-card h-100">
                    <img src="https://source.unsplash.com/random/300x200/?theater" class="card-img-top event-img" alt="Theater">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <span class="badge bg-danger">Theater</span>
                            <small class="text-muted">Aug 05, 2025</small>
                        </div>
                        <h5 class="card-title">Broadway Musical</h5>
                        <p class="card-text">Experience the magic of live theater with this award-winning musical production.</p>
                    </div>
                    <div class="card-footer bg-white border-0">
                        <a href="${pageContext.request.contextPath}/event/list" class="btn btn-outline-main w-100">View Details</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center mt-5">
            <a href="${pageContext.request.contextPath}/event/list" class="btn btn-main btn-lg">View All Events</a>
        </div>
    </div>
</section>

<!-- Newsletter Section -->
<section class="py-5">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6">
                <h2 class="fw-bold">Stay Updated</h2>
                <p class="lead">Subscribe to our newsletter to get the latest event updates and exclusive offers.</p>
            </div>
            <div class="col-md-6">
                <form class="d-flex">
                    <input type="email" class="form-control me-2" placeholder="Enter your email">
                    <button class="btn btn-main">Subscribe</button>
                </form>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="footer py-5">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 mb-4 mb-lg-0">
                <h5><i class="fas fa-ticket-alt me-2"></i>EventTickets</h5>
                <p class="mt-3">The best place to find and book tickets for all your favorite events.</p>
                <div class="social-icons mt-3">
                    <a href="#" class="text-white me-3"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="text-white me-3"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="text-white me-3"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="text-white"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            <div class="col-lg-2 col-md-6 mb-4 mb-lg-0">
                <h6>Quick Links</h6>
                <ul class="list-unstyled mt-3">
                    <li class="mb-2"><a href="${pageContext.request.contextPath}/event/list" class="text-white text-decoration-none">Events</a></li>
                    <li class="mb-2"><a href="${pageContext.request.contextPath}/user/login" class="text-white text-decoration-none">Login</a></li>
                    <li><a href="${pageContext.request.contextPath}/user/register" class="text-white text-decoration-none">Register</a></li>
                </ul>
            </div>
            <div class="col-lg-3 col-md-6 mb-4 mb-lg-0">
                <h6>Contact Us</h6>
                <ul class="list-unstyled mt-3">
                    <li class="mb-2"><i class="fas fa-map-marker-alt me-2"></i>123 Event Street, City</li>
                    <li class="mb-2"><i class="fas fa-phone me-2"></i>(123) 456-7890</li>
                    <li><i class="fas fa-envelope me-2"></i>info@eventtickets.com</li>
                </ul>
            </div>
            <div class="col-lg-3 col-md-6">
                <h6>Download Our App</h6>
                <p class="mt-3">Get our app for the best experience</p>
                <div class="mt-3">
                    <a href="#" class="btn btn-outline-light mb-2 me-2"><i class="fab fa-apple me-2"></i>App Store</a>
                    <a href="#" class="btn btn-outline-light"><i class="fab fa-google-play me-2"></i>Google Play</a>
                </div>
            </div>
        </div>
        <hr class="mt-4 bg-secondary">
        <div class="text-center">
            <p class="mb-0">&copy; 2025 Event Ticket Booking System. All rights reserved.</p>
        </div>
    </div>
</footer>

<!-- Bootstrap 5 JS with Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>