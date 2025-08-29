<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="doctor_home.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Generate Patient Bill</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        main {
            margin-left: 260px; /* Adjust based on sidebar width */
            margin-right: 20px;
            padding: 20px;
        }
        label {
            font-weight: 600;
            margin-top: 10px;
        }
        input {
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

<main>
    <div class="container-fluid py-4">
        <div class="row">
            <div class="col-12">
                <div class="card mb-4 shadow">
                    <div class="card-header pb-0">
                        <h5 class="text-primary">Generate Patient Bill</h5>
                    </div>
                    <div class="card-body px-4 pt-4 pb-2">
                        <form action="generateBill" method="post">
                            <div class="row">
                                <div class="col-md-6">
                                    <label>Appointment Sl No:</label>
                                    <input type="number" name="sl_no" id="sl_no" class="form-control" required onblur="fetchAppointmentDetails()" />
                                    
                                    <label>Patient Name:</label>
                                    <input type="text" name="pt_name" id="pt_name" class="form-control" readonly />
                                    
                                    <label>Doctor Name:</label>
                                    <input type="text" name="dr_name" id="dr_name" class="form-control" readonly />
                                    
                                    <label>Specialist:</label>
                                    <input type="text" name="specialist" id="specialist" class="form-control" readonly />
                                </div>

                                <div class="col-md-6">
                                    <label>Phone:</label>
                                    <input type="text" name="pt_phone" id="pt_phone" class="form-control" readonly />
                                    
                                    <label>Email:</label>
                                    <input type="text" name="pt_email" id="pt_email" class="form-control" readonly />
                                    
                                    <label>Date:</label>
                                    <input type="text" name="apt_date" id="apt_date" class="form-control" readonly />
                                    
                                    <label>Total Price:</label>
                                    <input type="text" name="total_price" class="form-control" required />
                                </div>
                            </div>

                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-success px-4">Generate Bill</button>
                            </div>
                        </form>

                        <c:if test="${not empty msg}">
                            <div class="alert alert-success mt-3 text-center">${msg}</div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<script>
function fetchAppointmentDetails() {
    const sl_no = document.getElementById("sl_no").value;
    if (!sl_no) return;

    fetch('getAppointmentDetails?sl_no=' + sl_no)
    .then(res => res.json())
    .then(data => {
        if (!data || Object.keys(data).length === 0) {
            alert("No appointment found for this Sl No.");
            return;
        }
        document.getElementById("pt_name").value = data.pt_name;
        document.getElementById("dr_name").value = data.dr_name;
        document.getElementById("specialist").value = data.specialist;
        document.getElementById("pt_phone").value = data.pt_phone;
        document.getElementById("pt_email").value = data.pt_email;
        document.getElementById("apt_date").value = data.apt_date;
    })
    .catch(err => console.error("Error fetching appointment details:", err));
}
</script>

</body>
</html>
