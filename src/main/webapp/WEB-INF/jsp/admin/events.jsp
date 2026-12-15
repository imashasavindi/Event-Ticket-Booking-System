<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Manage Events" />
</jsp:include>

<div class="row mb-4">
    <div class="col-md-6">
        <h2><i class="fas fa-calendar-week me-2"></i>Event Management</h2>
    </div>
    <div class="col-md-6 text-md-end">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-primary">
            <i class="fas fa-arrow-left me-1"></i>Back to Dashboard
        </a>
    </div>
</div>

<div class="card shadow mb-4">
    <div class="card-header bg-warning text-white">
        <h4 class="mb-0"><i class="fas fa-clock me-2"></i>Pending Events</h4>
    </div>
    <div class="card-body">
        <c:choose>
            <c:when test="${not empty pendingEvents}">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                        <tr>
                            <th>Name</th>
                            <th>Venue</th>
                            <th>Date</th>
                            <th>Price</th>
                            <th>Seats</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${pendingEvents}" var="event">
                            <tr>
                                <td>${event.name}</td>
                                <td>${event.venue}</td>
                                <td>
                                    <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
                                    <fmt:formatDate value="${parsedDate}" pattern="MMM dd, yyyy hh:mm a" />
                                </td>
                                <td>$${event.ticketPrice}</td>
                                <td>${event.availableSeats}/${event.totalSeats}</td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <a href="${pageContext.request.contextPath}/event/details/${event.id}" class="btn btn-sm btn-info">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/approve/${event.id}" class="btn btn-sm btn-success">
                                            <i class="fas fa-check"></i> Approve
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/reject/${event.id}" class="btn btn-sm btn-danger"
                                           onclick="return confirm('Are you sure you want to reject this event?');">
                                            <i class="fas fa-times"></i> Reject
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
                    <i class="fas fa-info-circle me-2"></i>No pending events.
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<div class="card shadow">
    <div class="card-header bg-success text-white">
        <h4 class="mb-0"><i class="fas fa-calendar-check me-2"></i>Approved Events</h4>
    </div>
    <div class="card-body">
        <c:choose>
            <c:when test="${not empty approvedEvents}">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                        <tr>
                            <th>Name</th>
                            <th>Venue</th>
                            <th>Date</th>
                            <th>Price</th>
                            <th>Seats</th>
                            <th>Popularity</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${approvedEvents}" var="event">
                            <tr>
                                <td>${event.name}</td>
                                <td>${event.venue}</td>
                                <td>
                                    <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
                                    <fmt:formatDate value="${parsedDate}" pattern="MMM dd, yyyy hh:mm a" />
                                </td>
                                <td>$${event.ticketPrice}</td>
                                <td>${event.availableSeats}/${event.totalSeats}</td>
                                <td>${event.popularity}</td>
                                <td>
                                    <div class="btn-group" role="group">
                                        <a href="${pageContext.request.contextPath}/event/details/${event.id}" class="btn btn-sm btn-info">
                                            <i class="fas fa-eye"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/event/edit/${event.id}" class="btn btn-sm btn-warning">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/event/delete/${event.id}" class="btn btn-sm btn-danger"
                                           onclick="return confirm('Are you sure you want to delete this event?');">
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
                    <i class="fas fa-info-circle me-2"></i>No approved events.
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />