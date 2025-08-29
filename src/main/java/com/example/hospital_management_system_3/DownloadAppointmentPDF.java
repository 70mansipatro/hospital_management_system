package com.example.hospital_management_system_3;

import java.io.IOException;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.itextpdf.text.BaseColor;
import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import jakarta.servlet.http.HttpServletResponse;

@Controller
public class DownloadAppointmentPDF {
     @Autowired
    private JdbcTemplate jdbc;

    @GetMapping("/downloadAppointment/{sl_no}")
    public void downloadSingleAppointment(@PathVariable("sl_no") int slNo, HttpServletResponse response) throws IOException, DocumentException {
        String sql = "SELECT * FROM appointment WHERE sl_no = ?";
        Map<String, Object> row = jdbc.queryForMap(sql, slNo);

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=appointment_" + slNo + ".pdf");

        Document document = new Document();
        PdfWriter.getInstance(document, response.getOutputStream());
        document.open();

        Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18, BaseColor.BLUE);
        Paragraph title = new Paragraph("Appointment Details", titleFont);
        title.setAlignment(Element.ALIGN_CENTER);
        document.add(title);
        document.add(new Paragraph(" ")); // Spacer

        // Appointment detail table
        PdfPTable table = new PdfPTable(2);
        table.setWidthPercentage(100);
        table.setSpacingBefore(10f);
        table.setSpacingAfter(10f);
        Font labelFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD);

        table.addCell(new Phrase("Doctor", labelFont));
        table.addCell(row.get("dr_name").toString());

        table.addCell(new Phrase("Specialist", labelFont));
        table.addCell(row.get("specialist").toString());

        table.addCell(new Phrase("Patient", labelFont));
        table.addCell(row.get("pt_name").toString());

        table.addCell(new Phrase("Phone", labelFont));
        table.addCell(row.get("pt_phone").toString());

        table.addCell(new Phrase("Email", labelFont));
        table.addCell(row.get("pt_email").toString());

        table.addCell(new Phrase("Appointment Date", labelFont));
        table.addCell(row.get("apt_date").toString());

        table.addCell(new Phrase("Status", labelFont));
        table.addCell(row.get("status").toString());

        document.add(table);
        document.close();
    }

    @GetMapping("/downloadBill/{id}")
public void downloadBillById(@PathVariable("id") int id, HttpServletResponse response) throws IOException, DocumentException {
    String sql = "SELECT * FROM bill WHERE id = ?";
    Map<String, Object> row = jdbc.queryForMap(sql, id);

    response.setContentType("application/pdf");
    response.setHeader("Content-Disposition", "attachment; filename=bill_" + id + ".pdf");

    Document document = new Document();
    PdfWriter.getInstance(document, response.getOutputStream());
    document.open();

    Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18, BaseColor.BLUE);
    Paragraph title = new Paragraph("Patient Bill Details", titleFont);
    title.setAlignment(Element.ALIGN_CENTER);
    document.add(title);
    document.add(new Paragraph(" ")); // Spacer

    PdfPTable table = new PdfPTable(2);
    table.setWidthPercentage(100);
    table.setSpacingBefore(10f);
    table.setSpacingAfter(10f);
    Font labelFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD);

    table.addCell(new Phrase("Patient Name", labelFont));
    table.addCell(row.get("pt_name").toString());

    table.addCell(new Phrase("Doctor Name", labelFont));
    table.addCell(row.get("dr_name").toString());

    table.addCell(new Phrase("Specialist", labelFont));
    table.addCell(row.get("specialist").toString());

    table.addCell(new Phrase("Appointment Date", labelFont));
    table.addCell(row.get("apt_date").toString());

    table.addCell(new Phrase("Total Price", labelFont));
    table.addCell("₹" + row.get("total_price").toString());

    table.addCell(new Phrase("Payment Status", labelFont));
    table.addCell(row.get("payment_status").toString());

    document.add(table);
    document.close();
}

}
