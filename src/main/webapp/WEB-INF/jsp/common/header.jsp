<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="en">--%>
<%--<head>--%>
<%--  <meta charset="UTF-8">--%>
<%--  <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--  <title>${param.title} - Event Ticket Booking</title>--%>
<%--  <!-- Bootstrap 5 CSS -->--%>
<%--  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">--%>
<%--  <!-- Font Awesome Icons -->--%>
<%--  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">--%>
<%--  <!-- Custom CSS -->--%>
<%--  <style>--%>
<%--    .navbar {--%>
<%--      background-color: #3a0ca3;--%>
<%--    }--%>
<%--    .navbar-brand, .nav-link {--%>
<%--      color: white !important;--%>
<%--    }--%>
<%--    .navbar-brand:hover, .nav-link:hover {--%>
<%--      color: #f0f0f0 !important;--%>
<%--    }--%>
<%--    .footer {--%>
<%--      background-color: #1a1a1a;--%>
<%--      color: white;--%>
<%--      padding: 20px 0;--%>
<%--      margin-top: 50px;--%>
<%--    }--%>
<%--    .page-content {--%>
<%--      min-height: calc(100vh - 200px);--%>
<%--    }--%>
<%--    .card-event {--%>
<%--      transition: transform 0.3s;--%>
<%--    }--%>
<%--    .card-event:hover {--%>
<%--      transform: translateY(-5px);--%>
<%--      box-shadow: 0 10px 20px rgba(0,0,0,0.1);--%>
<%--    }--%>
<%--    .btn-primary {--%>
<%--      background-color: #480ca8;--%>
<%--      border-color: #480ca8;--%>
<%--    }--%>
<%--    .btn-primary:hover {--%>
<%--      background-color: #3a0ca3;--%>
<%--      border-color: #3a0ca3;--%>
<%--    }--%>
<%--    .pagination .page-link {--%>
<%--      color: #480ca8;--%>
<%--    }--%>
<%--    .pagination .active .page-link {--%>
<%--      background-color: #480ca8;--%>
<%--      border-color: #480ca8;--%>
<%--    }--%>
<%--    .star-rating {--%>
<%--      color: #ffc107;--%>
<%--    }--%>
<%--  </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<!-- Navigation Bar -->--%>
<%--<nav class="navbar navbar-expand-lg navbar-dark mb-4">--%>
<%--  <div class="container">--%>
<%--    <a class="navbar-brand" href="${pageContext.request.contextPath}/event/list">--%>
<%--      <i class="fas fa-ticket-alt me-2"></i>Event Tickets--%>
<%--    </a>--%>
<%--    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"--%>
<%--            aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">--%>
<%--      <span class="navbar-toggler-icon"></span>--%>
<%--    </button>--%>
<%--    <div class="collapse navbar-collapse" id="navbarNav">--%>
<%--      <ul class="navbar-nav me-auto">--%>
<%--        <li class="nav-item">--%>
<%--          <a class="nav-link" href="${pageContext.request.contextPath}/event/list">--%>
<%--            <i class="fas fa-calendar-alt me-1"></i>Events--%>
<%--          </a>--%>
<%--        </li>--%>
<%--        <c:if test="${not empty sessionScope.user}">--%>
<%--          <li class="nav-item">--%>
<%--            <a class="nav-link" href="${pageContext.request.contextPath}/booking/history">--%>
<%--              <i class="fas fa-history me-1"></i>My Bookings--%>
<%--            </a>--%>
<%--          </li>--%>
<%--        </c:if>--%>
<%--<c:if test="${not empty sessionScope.user}">--%>
<%--        <li class="nav-item">--%>
<%--          <a class="nav-link" href="${pageContext.request.contextPath}/payment/history">--%>
<%--            <i class="fas fa-credit-card me-1"></i>My Payments--%>
<%--          </a>--%>
<%--        </li>--%>
<%--</c:if>--%>
<%--        <c:if test="${sessionScope.isAdmin == true}">--%>
<%--          <li class="nav-item">--%>
<%--            <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">--%>
<%--              <i class="fas fa-tachometer-alt me-1"></i>Admin--%>
<%--            </a>--%>
<%--          </li>--%>
<%--        </c:if>--%>
<%--      </ul>--%>
<%--      <ul class="navbar-nav">--%>
<%--        <c:choose>--%>
<%--          <c:when test="${empty sessionScope.user}">--%>
<%--            <li class="nav-item">--%>
<%--              <a class="nav-link" href="${pageContext.request.contextPath}/user/login">--%>
<%--                <i class="fas fa-sign-in-alt me-1"></i>Login--%>
<%--              </a>--%>
<%--            </li>--%>
<%--            <li class="nav-item">--%>
<%--              <a class="nav-link" href="${pageContext.request.contextPath}/user/register">--%>
<%--                <i class="fas fa-user-plus me-1"></i>Register--%>
<%--              </a>--%>
<%--            </li>--%>
<%--          </c:when>--%>
<%--          <c:otherwise>--%>
<%--            <li class="nav-item">--%>
<%--              <a class="nav-link" href="${pageContext.request.contextPath}/user/profile">--%>
<%--                <i class="fas fa-user me-1"></i>${sessionScope.user.username}--%>
<%--              </a>--%>
<%--            </li>--%>
<%--            <li class="nav-item">--%>
<%--              <a class="nav-link" href="${pageContext.request.contextPath}/user/logout">--%>
<%--                <i class="fas fa-sign-out-alt me-1"></i>Logout--%>
<%--              </a>--%>
<%--            </li>--%>
<%--          </c:otherwise>--%>
<%--        </c:choose>--%>
<%--      </ul>--%>
<%--    </div>--%>
<%--  </div>--%>
<%--</nav>--%>

<%--<!-- Page Content Container -->--%>
<%--<div class="container page-content">--%>
<%--<c:if test="${not empty param.success}">--%>
<%--  <div class="alert alert-success alert-dismissible fade show" role="alert">--%>
<%--      ${param.success}--%>
<%--    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>--%>
<%--  </div>--%>
<%--</c:if>--%>
<%--<c:if test="${not empty param.error}">--%>
<%--  <div class="alert alert-danger alert-dismissible fade show" role="alert">--%>
<%--      ${param.error}--%>
<%--    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>--%>
<%--  </div>--%>
<%--</c:if>--%>
<%--<c:if test="${not empty requestScope.success}">--%>
<%--  <div class="alert alert-success alert-dismissible fade show" role="alert">--%>
<%--      ${requestScope.success}--%>
<%--    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>--%>
<%--  </div>--%>
<%--</c:if>--%>
<%--<c:if test="${not empty requestScope.error}">--%>
<%--  <div class="alert alert-danger alert-dismissible fade show" role="alert">--%>
<%--      ${requestScope.error}--%>
<%--    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>--%>
<%--  </div>--%>
<%--</c:if>--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${param.title} - Event Ticket Booking</title>
  <!-- Bootstrap 5 CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome Icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <!-- Custom CSS -->
  <style>
    .navbar {
      background-color: #3a0ca3;
    }
    .navbar-brand, .nav-link {
      color: white !important;
    }
    .navbar-brand:hover, .nav-link:hover {
      color: #f0f0f0 !important;
    }
    .footer {
      background-color: #1a1a1a;
      color: white;
      padding: 20px 0;
      margin-top: 50px;
    }
    .page-content {
      min-height: calc(100vh - 200px);
    }
    .card-event {
      transition: transform 0.3s;
    }
    .card-event:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 20px rgba(0,0,0,0.1);
    }
    .btn-primary {
      background-color: #480ca8;
      border-color: #480ca8;
    }
    .btn-primary:hover {
      background-color: #3a0ca3;
      border-color: #3a0ca3;
    }
    .pagination .page-link {
      color: #480ca8;
    }
    .pagination .active .page-link {
      background-color: #480ca8;
      border-color: #480ca8;
    }
    .star-rating {
      color: #ffc107;
    }
  </style>
</head>
<body>
<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark mb-4">
  <div class="container">
    <a class="navbar-brand" href="${pageContext.request.contextPath}/event/list">
      <i class="fas fa-ticket-alt me-2"></i>Event Tickets
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
            aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/event/list">
            <i class="fas fa-calendar-alt me-1"></i>Events
          </a>
        </li>
        <c:if test="${not empty sessionScope.user}">
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/booking/history">
              <i class="fas fa-history me-1"></i>My Bookings
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/payment/history">
              <i class="fas fa-credit-card me-1"></i>My Payments
            </a>
          </li>
        </c:if>
        <c:if test="${sessionScope.isAdmin == true}">
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">
              <i class="fas fa-tachometer-alt me-1"></i>Admin
            </a>
          </li>
        </c:if>
      </ul>
      <ul class="navbar-nav">
        <c:choose>
          <c:when test="${empty sessionScope.user}">
            <li class="nav-item">
              <a class="nav-link" href="${pageContext.request.contextPath}/user/login">
                <i class="fas fa-sign-in-alt me-1"></i>Login
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="${pageContext.request.contextPath}/user/register">
                <i class="fas fa-user-plus me-1"></i>Register
              </a>
            </li>
          </c:when>
          <c:otherwise>
            <li class="nav-item">
              <a class="nav-link" href="${pageContext.request.contextPath}/user/profile">
                <i class="fas fa-user me-1"></i>${sessionScope.user.username}
              </a>
            </li>
            <li class="nav-item">
              <a class="nav-link" href="${pageContext.request.contextPath}/user/logout">
                <i class="fas fa-sign-out-alt me-1"></i>Logout
              </a>
            </li>
          </c:otherwise>
        </c:choose>
      </ul>
    </div>
  </div>
</nav>

<!-- Page Content Container -->
<div class="container page-content">
<c:if test="${not empty param.success}">
  <div class="alert alert-success alert-dismissible fade show" role="alert">
      ${param.success}
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
  </div>
</c:if>
<c:if test="${not empty param.error}">
  <div class="alert alert-danger alert-dismissible fade show" role="alert">
      ${param.error}
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
  </div>
</c:if>
<c:if test="${not empty requestScope.success}">
  <div class="alert alert-success alert-dismissible fade show" role="alert">
      ${requestScope.success}
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
  </div>
</c:if>
<c:if test="${not empty requestScope.error}">
  <div class="alert alert-danger alert-dismissible fade show" role="alert">
      ${requestScope.error}
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
  </div>
</c:if>