</div>
<!-- End Page Content Container -->

<!-- Footer -->
<footer class="footer mt-auto py-3">
  <div class="container">
    <div class="row">
      <div class="col-md-4">
        <h5>Event Ticket Booking System</h5>
        <p>Find and book tickets to your favorite events with ease.</p>
      </div>
      <div class="col-md-4">
        <h5>Quick Links</h5>
        <ul class="list-unstyled">
          <li><a href="${pageContext.request.contextPath}/event/list" class="text-light">Events</a></li>
          <c:if test="${not empty sessionScope.user}">
            <li><a href="${pageContext.request.contextPath}/booking/history" class="text-light">My Bookings</a></li>
            <li><a href="${pageContext.request.contextPath}/user/profile" class="text-light">Profile</a></li>
          </c:if>
        </ul>
      </div>
      <div class="col-md-4">
        <h5>Connect With Us</h5>
        <div class="social-icons">
          <a href="#" class="text-light me-2"><i class="fab fa-facebook-f"></i></a>
          <a href="#" class="text-light me-2"><i class="fab fa-twitter"></i></a>
          <a href="#" class="text-light me-2"><i class="fab fa-instagram"></i></a>
          <a href="#" class="text-light me-2"><i class="fab fa-linkedin-in"></i></a>
        </div>
      </div>
    </div>
    <hr class="bg-light">
    <div class="text-center">
      <p>&copy; 2025 Event Ticket Booking System. All Rights Reserved.</p>
    </div>
  </div>
</footer>

<!-- Bootstrap 5 JS with Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
<!-- Custom JavaScript -->
<script>
  // Auto close alerts after 5 seconds
  document.addEventListener('DOMContentLoaded', function() {
    setTimeout(function() {
      var alerts = document.querySelectorAll('.alert');
      alerts.forEach(function(alert) {
        var bsAlert = new bootstrap.Alert(alert);
        bsAlert.close();
      });
    }, 5000);
  });
</script>
</body>
</html>