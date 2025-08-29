<%@ page import="java.sql.*" %>
<%@ include file="admin_home.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
  .gradient-custom {
    background: linear-gradient(to right bottom, rgba(246, 211, 101, 1), rgb(8, 198, 236));
  }

  .s {
    display: block;
  }

  .h {
    display: none;
  }
</style>

<section class="vh-100" style="background-color: #f4f5f7;">
  <div class="container py-5 h-100">
    <div class="row d-flex justify-content-center align-items-center h-100">
      <div class="col col-lg-6 mb-4 mb-lg-0">
        <c:forEach var="admind" items="${admindata}">
          <div class="card mb-3" style="border-radius: .5rem;">
            <div class="row g-0">
              <div class="col-md-4 gradient-custom text-center text-white"
                style="border-top-left-radius: .5rem; border-bottom-left-radius: .5rem;">
                <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-chat/ava1-bg.webp"
                  alt="Avatar" class="img-fluid my-5" style="width: 80px;" />
                <h5>
                  <label class="s name-label">${admind.name}</label>
                  <input type="text" class="h name-input form-control" value="${admind.name}">
                </h5>

                <p>
                  <label class="s role-label">${admind.role}</label>
                </p>

                <!-- Hidden input to store sl_no -->
                <input type="hidden" class="slno" value="${admind.sl_no}">

                <!-- Buttons -->
                <input type="button" class="edit-btn s btn btn-outline-light mb-2" value="Edit">
                <input type="button" class="update-btn h btn btn-outline-light mb-2" value="Update">
              </div>
              <div class="col-md-8">
                <div class="card-body p-4">
                  <h6>Information</h6>
                  <hr class="mt-0 mb-4">
                  <div class="row pt-1">
                    <div class="col-6 mb-3">
                      <h6>Email</h6>
                      <p>
                        <label class="s text-muted email-label">${admind.email}</label>
                        <input type="text" class="h email-input form-control" value="${admind.email}">
                      </p>
                    </div>
                    <div class="col-6 mb-3">
                      <h6>Password</h6>
                      <p>
                        <label class="s text-muted password-label">${admind.password}</label>
                        <input type="text" class="h password-input form-control" value="${admind.password}">
                      </p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </div>
  </div>
</section>

<!-- jQuery (Make sure it's included) -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
  $(document).ready(function () {
    $(".edit-btn, .update-btn").click(function () {
      var $card = $(this).closest(".card");

      var btnVal = $(this).val();

      var sl_no = $card.find(".slno").val();
      var name = $card.find(".name-input").val();
      var email = $card.find(".email-input").val();
      var password = $card.find(".password-input").val();
      var role = $card.find(".role-label").text();

      if (btnVal === "Edit") {
        // Switch to editable mode
        $card.find(".name-label, .email-label, .password-label, .role-label").addClass("h").removeClass("s");
        $card.find(".name-input, .email-input, .password-input").addClass("s").removeClass("h");
        $card.find(".edit-btn").addClass("h").removeClass("s");
        $card.find(".update-btn").addClass("s").removeClass("h");
      } else if (btnVal === "Update") {
        // AJAX request to update
        $.ajax({
          url: "/update_admin",
          type: "POST",
          data: {
            sl_no: sl_no,
            name: name,
            email: email,
            password: password,
            role: role
          },
          success: function (res) {
            location.reload();
          },
          error: function () {
            alert("Failed to update. Check server.");
          }
        });
      }
    });
  });
</script>
