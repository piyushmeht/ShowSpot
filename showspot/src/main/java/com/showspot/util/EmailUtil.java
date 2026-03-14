package com.showspot.util;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.util.Properties;

public class EmailUtil {

    public static void sendTicketEmail(
            String toEmail,
            String seats,
            double amount,
            String showName,
            String venue) {

        final String fromEmail = "showspot18@gmail.com";
        final String appPassword = "eaonkqavdtlgtaaj";

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, appPassword);
                }
            }
        );

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(
                Message.RecipientType.TO,
                InternetAddress.parse(toEmail)
            );

            message.setSubject("🎟 ShowSpot Ticket Confirmation");

            message.setText(
                "🎟 ShowSpot Ticket Confirmation\n\n" +
                "Show Name: " + showName + "\n" +
                "Venue: " + venue + "\n" +
                "Seats: " + seats + "\n" +
                "Total Amount: ₹" + amount + "\n\n" +
                "Payment Status: SUCCESS\n\n" +
                "Enjoy your show!\n" +
                "Team ShowSpot"
            );

            Transport.send(message);
            System.out.println("✅ Email sent successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public static boolean sendOTPEmail(String toEmail, String otp) {

        final String fromEmail = "showspot18@gmail.com";
        final String appPassword = "eaonkqavdtlgtaaj";

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, appPassword);
                }
            });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(toEmail));

            message.setSubject("🔐 ShowSpot Email Verification OTP");

            message.setText(
                    "Your OTP is: " + otp
            );

            Transport.send(message);

            return true;   // ✅ success

        } catch (Exception e) {
            e.printStackTrace();
            return false;  // ❌ failed
        }
    }
}

