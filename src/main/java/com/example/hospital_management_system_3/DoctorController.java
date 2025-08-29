package com.example.hospital_management_system_3;
    
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import jakarta.servlet.http.HttpSession;

@Controller
public class DoctorController {
    @Autowired
    JdbcTemplate jdbc;

    @GetMapping("/doctor_home")
    public String doctor_home() {
        return "doctor_home";
    }

    @GetMapping("/doctor_user_data")
    public String doctor_user_data(Model model) {
        String sql = "select * from user_master where role='user'";
        List<Map<String, Object>> li = jdbc.queryForList(sql);
        model.addAttribute("userd", li);
        return "doctor_user_data";
    }

    @GetMapping("/doctor_appointment_data")
    public String doctor_appointment_data(Model model) {
        String sql = "select * from appointment where status='Approve' ";
        List<Map<String, Object>> li = jdbc.queryForList(sql);
        model.addAttribute("appointmentd", li);
        return "doctor_appointment_data";
    }

    @GetMapping("/doctor_faq_data")
    public String doctor_faq_data(Model model) {
        String sql = "select * from faq ";
        List<Map<String, Object>> li = jdbc.queryForList(sql);
        model.addAttribute("faqlist", li);
        return "doctor_faq_data";
    }

    @GetMapping("/doctor_contact_data")
    public String doctor_contact_data(Model model) {
        String sql = "select * from contact";
        List<Map<String, Object>> li = jdbc.queryForList(sql);
        model.addAttribute("contactd", li);
        return "doctor_contact_data";
    }

    @GetMapping("/doctor_pending_appointment_data")
    public String doctor_pending_appointment_data(Model model) {
        String sql = "select * from appointment where status='Pending'";
        List<Map<String, Object>> li = jdbc.queryForList(sql);
        model.addAttribute("pending_appointmentd", li);
        return "doctor_pending_appointment_data";
    }
   

    @GetMapping("/doctor_dashboard")
    String doctor_dashboard(Model m) {
        String sql = "SELECT COUNT(*) from user_master where role='user'";
        String sql1 = "SELECT COUNT(*) from user_master where role='admin'";
        String sql2 = "SELECT COUNT(*) from appointment";
        String sql3 = "SELECT COUNT(*) from user_master where role='doctor'";
        String sql4 = "SELECT COUNT(*) from appointment where status='Pending'";
        String sql5 = "SELECT COUNT(*) from contact ";
        int userCount = jdbc.queryForObject(sql, Integer.class);
        int adminCount = jdbc.queryForObject(sql1, Integer.class);
        int appointmentCount = jdbc.queryForObject(sql2, Integer.class);
        int doctorCount = jdbc.queryForObject(sql3, Integer.class);
        int appointmentCountp = jdbc.queryForObject(sql4, Integer.class);
        int msgCount = jdbc.queryForObject(sql5, Integer.class);
        m.addAttribute("userCount", userCount);
        m.addAttribute("adminCount", adminCount);
        m.addAttribute("appointmentCount", appointmentCount);
        m.addAttribute("doctorCount", doctorCount);
        m.addAttribute("appointmentCountp", appointmentCountp);
        m.addAttribute("msgCount", msgCount);
        return "doctor_dashboard";
    }
    @GetMapping("/doctor_profile")
    public String admin_profile(Model model,HttpSession session) {
        String email = (String) session.getAttribute("email");
        String sql = "select * from user_master where email='"+email+"' and role='doctor'";
        List<Map<String, Object>> li = jdbc.queryForList(sql);
        model.addAttribute("doctordata", li);
        return "doctor_profile";
    }
     @GetMapping("/generateBillPage")
    public String showBillForm() {
        return "generateBill"; // JSP file name: generateBill.jsp
    }

    @GetMapping("/getAppointmentDetails")
    @ResponseBody
    public Map<String, Object> getAppointmentDetails(@RequestParam("sl_no") int slNo) {
        String sql = "SELECT pt_name, dr_name, specialist, pt_phone, pt_email, apt_date FROM appointment WHERE sl_no = ?";
        try {
            return jdbc.queryForMap(sql, slNo);
        } catch (Exception e) {
            return new HashMap<>(); // empty if not found
        }
    }

    @PostMapping("/generateBill")
    public String generateBill(@RequestParam int sl_no,
                               @RequestParam String pt_name,
                               @RequestParam String dr_name,
                               @RequestParam String specialist,
                               @RequestParam String pt_phone,
                               @RequestParam String pt_email,
                               @RequestParam String apt_date,
                               @RequestParam String total_price,
                               Model model) {

        String sql = "INSERT INTO bill(sl_no, pt_name, dr_name, specialist, pt_phone, pt_email, apt_date, total_price, payment_status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'pending')";
        jdbc.update(sql, sl_no, pt_name, dr_name, specialist, pt_phone, pt_email, apt_date, total_price);

        model.addAttribute("msg", "Bill generated successfully!");
        return "generateBill";
    }
        @GetMapping("/viewBill")
    public String viewBill(Model model) {
        String sql = "SELECT * FROM bill";
        List<Map<String, Object>> bills = jdbc.queryForList(sql);
        model.addAttribute("bills", bills);
        return "viewBill";
    }

    @PostMapping("/markAsPaid/{id}")
    public String markAsPaid(@PathVariable("id") int id) {
        String sql = "UPDATE bill SET payment_status='Paid' WHERE id=?";
        jdbc.update(sql, id);
        return "redirect:/viewBill";
    }

}
