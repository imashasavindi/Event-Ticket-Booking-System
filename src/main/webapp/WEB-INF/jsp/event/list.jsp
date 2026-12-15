<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="Events" />
</jsp:include>

<div class="row mb-4">
  <div class="col-md-6">
    <h2><i class="fas fa-calendar-alt me-2"></i>Upcoming Events</h2>
  </div>
  <div class="col-md-6 text-md-end">
    <c:if test="${sessionScope.user.admin}">
      <a href="${pageContext.request.contextPath}/event/create" class="btn btn-primary">
        <i class="fas fa-plus me-1"></i>Create Event
      </a>
    </c:if>
  </div>
</div>

<div class="card shadow mb-4">
  <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
    <h6 class="m-0 font-weight-bold text-primary">Sort by:</h6>
    <div class="dropdown no-arrow">
      <a href="${pageContext.request.contextPath}/event/list?sortBy=date" class="btn btn-sm ${sortBy eq 'date' ? 'btn-primary' : 'btn-outline-primary'}">
        <i class="fas fa-calendar me-1"></i>Date
      </a>
      <a href="${pageContext.request.contextPath}/event/list?sortBy=popularity" class="btn btn-sm ${sortBy eq 'popularity' ? 'btn-primary' : 'btn-outline-primary'}">
        <i class="fas fa-fire me-1"></i>Popularity
      </a>
    </div>
  </div>
  <div class="card-body">
    <c:choose>
      <c:when test="${not empty events}">
        <div class="row">
          <c:forEach items="${events}" var="event">
            <div class="col-md-4 mb-4">
              <div class="card h-100">
                <div class="card-header bg-primary text-white">
                  <h5 class="mb-0">${event.name}</h5>
                </div>
                <div class="card-body">
                  <p><i class="fas fa-map-marker-alt text-primary me-2"></i>${event.venue}</p>
                  <p><i class="fas fa-calendar-day text-primary me-2"></i>
                    <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
                    <fmt:formatDate value="${parsedDate}" pattern="MMM dd, yyyy hh:mm a" />
                  </p>
                  <p><i class="fas fa-ticket-alt text-primary me-2"></i>$${event.ticketPrice}</p>
                  <p><i class="fas fa-chair text-primary me-2"></i>${event.availableSeats} seats available</p>
                  <c:if test="${event.availableSeats > 0}">
                    <div class="progress mb-2">
                      <div class="progress-bar bg-success" role="progressbar"
                           style="width: ${event.availableSeats * 100 / event.totalSeats}%"
                           aria-valuenow="${event.availableSeats}" aria-valuemin="0" aria-valuemax="${event.totalSeats}">
                          ${event.availableSeats}/${event.totalSeats}
                      </div>
                    </div>
                  </c:if>
                  <c:if test="${event.availableSeats == 0}">
                    <div class="alert alert-danger mb-2">Sold Out</div>
                  </c:if>
                </div>
                <div class="card-footer">
                  <a href="${pageContext.request.contextPath}/event/details/${event.id}" class="btn btn-primary">
                    <i class="fas fa-info-circle me-1"></i>Details
                  </a>
                  <c:if test="${event.availableSeats > 0}">
                    <a href="${pageContext.request.contextPath}/booking/book/${event.id}" class="btn btn-success">
                      <i class="fas fa-ticket-alt me-1"></i>Book
                    </a>
                  </c:if>
                </div>
              </div>
            </div>
          </c:forEach>
        </div>
      </c:when>
      <c:otherwise>
        <div class="alert alert-info">
          <i class="fas fa-info-circle me-2"></i>No events available. Check back later!
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<jsp:include page="../common/footer.jsp" />