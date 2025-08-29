<%@ include file="component/cdn.jsp" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script>
    // Function to validate the form
    function validateForm() {
        var spl = document.forms["appointmentForm"]["spl"].value;
        var doctor = document.forms["appointmentForm"]["doctor"].value;
        var name = document.forms["appointmentForm"]["name"].value;
        var email = document.forms["appointmentForm"]["email"].value;
        var date = document.forms["appointmentForm"]["date"].value;
        var phone_no = document.forms["appointmentForm"]["phone_no"].value;
        

        // Check if any field is empty
        if (spl == "Select A Service" || doctor == "Select Doctor" || name == "" || email == "" || date == "" || phone_no == "") {
            alert("Please fill the all details ");
            return false;
        }

        // Validate email format
        var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            alert("Please enter a valid email address");
            return false;
        }

        // Validate phone number format
        var phoneRegex = /^\d{10}$/;
        if (!phoneRegex.test(phone_no)) {
            alert("Please enter a valid phone number");
            return false;
        }
        return true;
    }
</script>

    <head>
        <meta charset="utf-8">
        <title>Thala Medical</title>
        <meta content="width=device-width, initial-scale=1.0" name="viewport">
        <meta content="Free HTML Templates" name="keywords">
        <meta content="Free HTML Templates" name="description">

        <!-- Favicon -->
        <link href="assets/img1/favicon.ico" rel="icon">

        <!-- Google Web Fonts -->
        <link rel="preconnect" href="https://fonts.gstatic.com">
        <link
            href="https://fonts.googleapis.com/css2?family=Jost:wght@500;600;700&family=Open+Sans:wght@400;600&display=swap"
            rel="stylesheet">

        <!-- Icon Font Stylesheet -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

        <!-- Libraries Stylesheet -->
        <link href="assets/lib1/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
        <link href="assets/lib1/animate/animate.min.css" rel="stylesheet">
        <link href="assets/lib1/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />
        <link href="assets/lib1/twentytwenty/twentytwenty.css" rel="stylesheet" />

        <!-- Customized Bootstrap Stylesheet -->
        <link href="assets/css1/bootstrap.min.css" rel="stylesheet">

        <!-- Template Stylesheet -->
        <link href="assets/css1/style.css" rel="stylesheet">
    </head>

    <!DOCTYPE html>
    <html lang="en">

    <body>
        <%@ include file="component/appointment_navbar.jsp" %>

            <!-- Full Screen Search Start -->
            <div class="modal fade" id="searchModal" tabindex="-1">
                <div class="modal-dialog modal-fullscreen">
                    <div class="modal-content" style="background: rgba(9, 30, 62, .7);">
                        <div class="modal-header border-0">
                            <button type="button" class="btn bg-white btn-close" data-bs-dismiss="modal"
                                aria-label="Close"></button>
                        </div>
                        <div class="modal-body d-flex align-items-center justify-content-center">
                            <div class="input-group" style="max-width: 600px;">
                                <input type="text" class="form-control bg-transparent border-primary p-3"
                                    placeholder="Type search keyword">
                                <button class="btn btn-primary px-4"><i class="bi bi-search"></i></button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Full Screen Search End -->


            <!-- Hero Start -->
            <div class="container-fluid bg-primary py-5 hero-header mb-5">
                <div class="row py-3">
                    <div class="col-12 text-center">
                        <h1 class="display-3 text-white animated zoomIn">Appointment</h1>
                        <a href="/appointment" class="h4 text-white">Home</a>
                        <i class="far fa-circle text-white px-2"></i>
                        <a href="/View_Appointment" class="h4 text-white">Appointment</a>
                    </div>
                </div>
            </div>
            <!-- Hero End -->
<script>
window.onload = function() {
    msg = "${msg}";
    if (msg) {
        alert(msg);
    }
}
</script>
            <!-- Appointment Start -->
<div class="container-fluid bg-primary bg-appointment mb-5 wow fadeInUp" data-wow-delay="0.1s" style="margin-top: 90px;">
    <div class="container py-4">
        <table id="dataTable" style="width: 100%; border-collapse: collapse; color: white; text-align: center;">
            <thead>
                <tr style="background-color: rgba(255, 255, 255, 0.1);">
                    <th style="padding: 10px; border: 1px solid white;">Sl No.</th>
                    <th style="padding: 10px; border: 1px solid white;">Doctor</th>
                    <th style="padding: 10px; border: 1px solid white;">Specialist</th>
                    <th style="padding: 10px; border: 1px solid white;">Patient</th>
                    <th style="padding: 10px; border: 1px solid white;">Patient Number</th>
                    <th style="padding: 10px; border: 1px solid white;">Patient Email</th>
                    <th style="padding: 10px; border: 1px solid white;">Appointment Date</th>
                    <th style="padding: 10px; border: 1px solid white;">Status</th>
                    <th style="padding: 10px; border: 1px solid white;">Cancel</th>
                    <th style="padding: 10px; border: 1px solid white;">Download</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty appointmentd}">
                        <tr>
                            <td colspan="9" style="padding: 20px; color: white; font-weight: bold;">No appointment available</td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="appointment" items="${appointmentd}">
                            <tr>
                                <td style="padding: 10px; border: 1px solid white;">${appointment.sl_no}</td>
                                <td style="padding: 10px; border: 1px solid white;">${appointment.dr_name}</td>
                                <td style="padding: 10px; border: 1px solid white;">${appointment.specialist}</td>
                                <td style="padding: 10px; border: 1px solid white;">${appointment.pt_name}</td>
                                <td style="padding: 10px; border: 1px solid white;">${appointment.pt_phone}</td>
                                <td style="padding: 10px; border: 1px solid white;">${appointment.pt_email}</td>
                                <td style="padding: 10px; border: 1px solid white;">${appointment.apt_date}</td>
                                <td style="padding: 10px; border: 1px solid white;">${appointment.status}</td>
                               <td style="padding: 10px; border: 1px solid white;">
                                   <c:choose>
                                        <c:when test="${appointment.status == 'Approve'}">
                                            <button type="button" class="btn btn-secondary btn-sm" disabled>Cancel</button>
                                        </c:when>
                                        <c:otherwise>
                                            <form action="cancelAppointment/${appointment.sl_no}" method="post" style="display:inline;">
                                                <button type="submit" class="btn btn-danger btn-sm"
                                                        onclick="return confirm('Are you sure you want to cancel this appointment?');">
                                                    Cancel
                                                </button>
                                            </form>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="padding: 10px; border: 1px solid white;">
                                    <a href="downloadAppointment/${appointment.sl_no}" class="btn btn-light btn-sm" target="_blank">PDF</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</div>


            <!-- Appointment End -->



            <div>
                <span>
                    &nbsp;
                    &nbsp;
                </span>
            </div>
            <!-- Back to Top -->
            <a href="#" class="btn btn-lg btn-primary btn-lg-square rounded back-to-top"><i
                    class="bi bi-arrow-up"></i></a>


            <!-- JavaScript Libraries -->
            <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
            <script src="assets/lib1/wow/wow.min.js"></script>
            <script src="assets/lib1/easing/easing.min.js"></script>
            <script src="assets/lib1/waypoints/waypoints.min.js"></script>
            <script src="assets/lib1/owlcarousel/owl.carousel.min.js"></script>
            <script src="assets/lib1/tempusdominus/js/moment.min.js"></script>
            <script src="assets/lib1/tempusdominus/js/moment-timezone.min.js"></script>
            <script src="assets/lib1/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>
            <script src="assets/lib1/twentytwenty/jquery.event.move.js"></script>
            <script src="assets/lib1/twentytwenty/jquery.twentytwenty.js"></script>

            <!-- Template Javascript -->
            <script src="js1/main.js"></script>
            <!-- footer start -->

            <%@ include file="component/footer.jsp" %>

            <!-- footer end -->
    </body>

    </html>