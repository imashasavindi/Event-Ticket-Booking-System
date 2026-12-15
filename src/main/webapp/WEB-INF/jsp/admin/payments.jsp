<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - Payment Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<jsp:include page="../common/header.jsp" />

<div class="container mt-5">
    <div class="row">
        <div class="col-md-12">
            <h2>Payment Management</h2>

            <c:if test="${not empty param.success}">
                <div class="alert alert-success" role="alert">
                    Operation completed successfully!
                </div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger" role="alert">
                    An error occurred: ${param.error}
                </div>
            </c:if>

            <c:choose>
                <c:when test="${not empty payments}">
                    <table class="table table-striped">
                        <thead>
                        <tr>
                            <th>Payment ID</th>
                            <th>Event</th>
                            <th>Amount</th>
                            <th>Payment Date</th>
                            <th>Payment Method</th>
                            <th>Transaction ID</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="payment" items="${payments}">
                            <tr>
                                <td>${payment.id}</td>
                                <td>
                                    <c:set var="eventAttr" value="event-${payment.id}" />
                                    <c:if test="${not empty requestScope[eventAttr]}">
                                        <a href="${pageContext.request.contextPath}/event/details/${requestScope[eventAttr].id}">
                                                ${requestScope[eventAttr].name}
                                        </a>
                                    </c:if>
                                    <c:if test="${empty requestScope[eventAttr]}">
                                        <c:set var="bookingAttr" value="booking-${payment.id}" />
                                        Event #${requestScope[bookingAttr].eventId}
                                    </c:if>
                                </td>
                                <td>$<fmt:formatNumber value="${payment.amount}" pattern="#,##0.00" /></td>
                                <td>${payment.paymentTime.toLocalDate()}</td>
                                <td>${payment.paymentMethod}</td>
                                <td>${payment.transactionId}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${payment.status eq 'COMPLETED'}">
                                            <span class="badge bg-success">Completed</span>
                                        </c:when>
                                        <c:when test="${payment.status eq 'PENDING'}">
                                            <span class="badge bg-warning">Pending</span>
                                        </c:when>
                                        <c:when test="${payment.status eq 'FAILED'}">
                                            <span class="badge bg-danger">Failed</span>
                                        </c:when>
                                        <c:when test="${payment.status eq 'REFUNDED'}">
                                            <span class="badge bg-info">Refunded</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary">${payment.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:if test="${payment.status eq 'COMPLETED'}">
                                        <a href="${pageContext.request.contextPath}/admin/refundPayment/${payment.id}"
                                           class="btn btn-sm btn-warning"
                                           onclick="return confirm('Are you sure you want to refund this payment?')">
                                            Refund
                                        </a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-info" role="alert">
                        No payments found.
                    </div>
                </c:otherwise>
            </c:choose>

            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-primary">Back to Dashboard</a>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

<script src="${pageContext.request.contextPath}/js/jquery.min.js"></script>
<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>