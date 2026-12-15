<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="My Bookings" />
</jsp:include>

<div class="row mb-4">
  <div class="col-md-6">
    <h2><i class="fas fa-ticket-alt me-2"></i>My Bookings</h2>
  </div>
  <div class="col-md-6 text-md-end">
    <a href="${pageContext.request.contextPath}/event/list" class="btn btn-outline-primary">
      <i class="fas fa-arrow-left me-1"></i>Back to Events
    </a>
  </div>
</div>

<div class="card shadow">
  <div class="card-header bg-primary text-white">
    <h4 class="mb-0">Booking History</h4>
  </div>
  <div class="card-body">
    <c:if test="${not empty success}">
      <div class="alert alert-success">
        <i class="fas fa-check-circle me-2"></i>${success}
      </div>
    </c:if>
    <c:if test="${not empty error}">
      <div class="alert alert-danger">
        <i class="fas fa-exclamation-circle me-2"></i>${error}
      </div>
    </c:if>

    <c:choose>
      <c:when test="${not empty bookings}">
        <div class="table-responsive">
          <table class="table table-hover">
            <thead>
            <tr>
              <th>Booking ID</th>
              <th>Event</th>
              <th>Date</th>
              <th>Tickets</th>
              <th>Status</th>
              <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${bookings}" var="booking">
              <tr>
                <td>${booking.id}</td>
                <td>
                  <c:set var="eventAttr" value="event-${booking.id}" />
                  <c:if test="${not empty requestScope[eventAttr]}">
                    <a href="${pageContext.request.contextPath}/event/details/${booking.eventId}">
                        ${requestScope[eventAttr].name}
                    </a>
                  </c:if>
                  <c:if test="${empty requestScope[eventAttr]}">
                    Event #${booking.eventId}
                  </c:if>
                </td>
                <td>
                  <fmt:parseDate value="${booking.bookingTime}" pattern="yyyy-MM-dd'T'HH:mm" var="bookingDate" type="both" />
                  <fmt:formatDate value="${bookingDate}" pattern="MMM dd, yyyy" />
                </td>
                <td>${booking.numberOfTickets}</td>
                <td>
                  <c:choose>
                    <c:when test="${booking.cancelled}">
                      <span class="badge bg-danger">Cancelled</span>
                    </c:when>
                    <c:otherwise>
                      <span class="badge bg-success">Confirmed</span>
                    </c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <c:if test="${!booking.cancelled}">
                    <a href="${pageContext.request.contextPath}/booking/cancel/${booking.id}"
                       class="btn btn-sm btn-danger"
                       onclick="return confirm('Are you sure you want to cancel this booking?');">
                      <i class="fas fa-times"></i> Cancel
                    </a>
                  </c:if>
                </td>
              </tr>
            </c:forEach>
            </tbody>
          </table>
        </div>
      </c:when>
      <c:otherwise>
        <div class="alert alert-info">
          <i class="fas fa-info-circle me-2"></i>You don't have any bookings yet.
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<jsp:include page="../common/footer.jsp" />