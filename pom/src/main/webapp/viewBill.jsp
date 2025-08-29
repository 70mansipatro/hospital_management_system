<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="doctor_home.jsp" %>

<!-- Adjust the margin-left based on your sidebar width -->
<div class="container-fluid py-4" style="margin-left: 260px; max-width: calc(100% - 260px);">
  <div class="row">
    <div class="col-12">
      <div class="card mb-4">
        <div class="card-header pb-0 d-flex justify-content-between align-items-center">
          <h6>Bill Records</h6>
          <input type="text" id="search" class="form-control w-25" placeholder="Search by Sl No" onkeyup="searchBill()" />
        </div>
        <div class="card-body px-3 pt-0 pb-2">
          <div class="table-responsive p-0">
            <table class="table align-items-center mb-0" id="billTable">
              <thead>
                <tr>
                  <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Sl No</th>
                  <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Patient</th>
                  <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Doctor</th>
                  <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Specialist</th>
                  <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Date</th>
                  <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Total</th>
                  <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Status</th>
                  <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Action</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="bill" items="${bills}">
                  <tr>
                    <td>${bill.sl_no}</td>
                    <td>${bill.pt_name}</td>
                    <td>${bill.dr_name}</td>
                    <td>${bill.specialist}</td>
                    <td>${bill.apt_date}</td>
                    <td>${bill.total_price}</td>
                    <td>
                      <c:choose>
                        <c:when test="${fn:toLowerCase(bill.payment_status) == 'pending'}">
                          <span class="badge bg-danger">Pending</span>
                        </c:when>
                        <c:otherwise>
                          <span class="badge bg-success">Paid</span>
                        </c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <c:if test="${fn:toLowerCase(bill.payment_status) == 'pending'}">
                        <form action="markAsPaid/${bill.id}" method="post" style="display:inline;">
                          <button type="submit" class="btn btn-sm btn-success">Mark as Paid</button>
                        </form>
                      </c:if>
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
  function searchBill() {
    const input = document.getElementById("search").value.toLowerCase();
    const rows = document.querySelectorAll("#billTable tbody tr");

    rows.forEach(row => {
      const sl_no = row.children[0].innerText.toLowerCase();
      row.style.display = sl_no.includes(input) || input === '' ? '' : 'none';
    });
  }
</script>
