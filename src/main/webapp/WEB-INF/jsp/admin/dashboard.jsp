<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Admin Dashboard" />
</jsp:include>

<div class="row mb-4">
    <div class="col-md-12">
        <h2><i class="fas fa-tachometer-alt me-2"></i>Admin Dashboard</h2>
    </div>
</div>

<div class="row mb-4">
    <div class="col-md-3">
        <div class="card bg-primary text-white mb-4">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h4 class="mb-0">${userCount}</h4>
                        <div>Users</div>
                    </div>
                    <i class="fas fa-users fa-3x"></i>
                </div>
            </div>
            <div class="card-footer d-flex align-items-center justify-content-between">
                <a class="small text-white stretched-link" href="${pageContext.request.contextPath}/admin/users">View Details</a>
                <div class="small text-white"><i class="fas fa-angle-right"></i></div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card bg-success text-white mb-4">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h4 class="mb-0">${eventCount}</h4>
                        <div>Events</div>
                    </div>
                    <i class="fas fa-calendar-alt fa-3x"></i>
                </div>
            </div>
            <div class="card-footer d-flex align-items-center justify-content-between">
                <a class="small text-white stretched-link" href="${pageContext.request.contextPath}/admin/events">View Details</a>
                <div class="small text-white"><i class="fas fa-angle-right"></i></div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card bg-warning text-white mb-4">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h4 class="mb-0">${pendingEvents.size()}</h4>
                        <div>Pending Events</div>
                    </div>
                    <i class="fas fa-clock fa-3x"></i>
                </div>
            </div>
            <div class="card-footer d-flex align-items-center justify-content-between">
                <a class="small text-white stretched-link" href="${pageContext.request.contextPath}/admin/events">View Details</a>
                <div class="small text-white"><i class="fas fa-angle-right"></i></div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card bg-info text-white mb-4">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h4 class="mb-0">Payments</h4>
                        <div>Transaction History</div>
                    </div>
                    <i class="fas fa-money-bill-wave fa-3x"></i>
                </div>
            </div>
            <div class="card-footer d-flex align-items-center justify-content-between">
                <a class="small text-white stretched-link" href="${pageContext.request.contextPath}/admin/payments">View Details</a>
                <div class="small text-white"><i class="fas fa-angle-right"></i></div>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-6">
        <div class="card shadow mb-4">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0"><i class="fas fa-clock me-2"></i>Pending Events</h4>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${not empty pendingEvents}">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>Event Name</th>
                                    <th>Date</th>
                                    <th>Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${pendingEvents}" var="event">
                                    <tr>
                                        <td>${event.name}</td>
                                        <td>
                                            <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
                                            <fmt:formatDate value="${parsedDate}" pattern="MMM dd, yyyy" />
                                        </td>
                                        <td>
                                            <div class="btn-group" role="group">
                                                <a href="${pageContext.request.contextPath}/event/details/${event.id}" class="btn btn-sm btn-info">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <a href="${pageContext.request.contextPath}/admin/approve/${event.id}" class="btn btn-sm btn-success">
                                                    <i class="fas fa-check"></i>
                                                </a>
                                                <a href="${pageContext.request.contextPath}/admin/reject/${event.id}" class="btn btn-sm btn-danger"
                                                   onclick="return confirm('Are you sure you want to reject this event?');">
                                                    <i class="fas fa-times"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>No pending events to approve.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="col-md-6">
        <div class="card shadow mb-4">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0"><i class="fas fa-star me-2"></i>Latest Reviews</h4>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${not empty reviews}">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>Event</th>
                                    <th>Rating</th>
                                    <th>Date</th>
                                    <th>Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${reviews}" var="review" end="4">
                                    <tr>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/event/details/${review.eventId}">Event #${review.eventId}</a>
                                        </td>
                                        <td>
                                            <div class="star-rating">
                                                <c:forEach begin="1" end="5" var="i">
                                                    <i class="fas fa-star${i <= review.rating ? '' : '-o'}"></i>
                                                </c:forEach>
                                            </div>
                                        </td>
                                        <td>
                                            <fmt:parseDate value="${review.reviewDate}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedReviewDate" type="both" />
                                            <fmt:formatDate value="${parsedReviewDate}" pattern="MMM dd, yyyy" />
                                        </td>
                                        <td>
                                            <div class="btn-group" role="group">
                                                <a href="${pageContext.request.contextPath}/event/details/${review.eventId}" class="btn btn-sm btn-info">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <a href="${pageContext.request.contextPath}/admin/deleteReview/${review.id}" class="btn btn-sm btn-danger"
                                                   onclick="return confirm('Are you sure you want to delete this review?');">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle me-2"></i>No reviews yet.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-12">
        <div class="card shadow">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0"><i class="fas fa-cog me-2"></i>Quick Actions</h4>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-2">
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/event/create" class="btn btn-lg btn-outline-primary">
                                <i class="fas fa-calendar-plus fa-2x mb-2"></i><br>
                                Create Event
                            </a>
                        </div>
                    </div>
                    <div class="col-md-2">
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-lg btn-outline-primary">
                                <i class="fas fa-users-cog fa-2x mb-2"></i><br>
                                Manage Users
                            </a>
                        </div>
                    </div>
                    <div class="col-md-2">
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-lg btn-outline-primary">
                                <i class="fas fa-calendar-week fa-2x mb-2"></i><br>
                                Manage Events
                            </a>
                        </div>
                    </div>
                    <div class="col-md-2">
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/admin/payments" class="btn btn-lg btn-outline-primary">
                                <i class="fas fa-money-bill-wave fa-2x mb-2"></i><br>
                                Manage Payments
                            </a>
                        </div>
                    </div>
                    <div class="col-md-2">
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/event/list" class="btn btn-lg btn-outline-primary">
                                <i class="fas fa-home fa-2x mb-2"></i><br>
                                Home Page
                            </a>
                        </div>
                    </div>
                    <div class="col-md-2">
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/user/logout" class="btn btn-lg btn-outline-danger">
                                <i class="fas fa-sign-out-alt fa-2x mb-2"></i><br>
                                Logout
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />