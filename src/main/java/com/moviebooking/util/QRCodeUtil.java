package com.moviebooking.util;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.QRCodeWriter;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;
import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.util.Base64;
import java.util.EnumMap;
import java.util.Map;

/**
 * QR Code generation utility using ZXing (bundled in pom.xml).
 * Returns a Base64 data URI so no external API call is needed.
 */
public class QRCodeUtil {

    /**
     * Generate QR code as a Base64 PNG data URI: "data:image/png;base64,..."
     * Falls back to Google Charts API if ZXing fails.
     */
    public static String getQRCodeUrl(String data, int size) {
        try {
            Map<EncodeHintType, Object> hints = new EnumMap<>(EncodeHintType.class);
            hints.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.M);
            hints.put(EncodeHintType.MARGIN, 2);
            hints.put(EncodeHintType.CHARACTER_SET, "UTF-8");

            QRCodeWriter writer = new QRCodeWriter();
            BitMatrix matrix = writer.encode(data, BarcodeFormat.QR_CODE, size, size, hints);

            BufferedImage image = MatrixToImageWriter.toBufferedImage(matrix);
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            ImageIO.write(image, "PNG", baos);
            String base64 = Base64.getEncoder().encodeToString(baos.toByteArray());
            return "data:image/png;base64," + base64;

        } catch (Exception e) {
            System.err.println("ZXing QR generation failed, falling back to API: " + e.getMessage());
            // Fallback: external API
            return "https://api.qrserver.com/v1/create-qr-code/?size=" + size + "x" + size
                    + "&data=" + java.net.URLEncoder.encode(data, java.nio.charset.StandardCharsets.UTF_8);
        }
    }

    /**
     * Generate booking QR data string
     */
    public static String buildBookingQRData(String bookingCode, String movieTitle,
            String theatre, String showDate, String showTime, String seats) {
        return String.format("BOOKING:%s|MOVIE:%s|THEATRE:%s|DATE:%s|TIME:%s|SEATS:%s",
                bookingCode, movieTitle, theatre, showDate, showTime, seats);
    }
}
