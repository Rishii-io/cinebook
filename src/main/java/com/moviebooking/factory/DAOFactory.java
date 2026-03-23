package com.moviebooking.factory;

import com.moviebooking.dao.*;
import com.moviebooking.dao.impl.*;

/**
 * Factory Pattern + Singleton - Creates and caches DAO instances
 */
public class DAOFactory {
    private static DAOFactory instance;
    private UserDAO userDAO;
    private MovieDAO movieDAO;
    private ShowDAO showDAO;
    private BookingDAO bookingDAO;
    private SeatDAO seatDAO;
    private PaymentDAO paymentDAO;
    private CouponDAO couponDAO;
    private ReviewDAO reviewDAO;
    private OTPDAO otpDAO;
    private TokenDAO tokenDAO;
    private AdminDAO adminDAO;
    private TheatreDAO theatreDAO;
    private CategoryDAO categoryDAO;
    private NotificationDAO notificationDAO;
    private WishlistDAO wishlistDAO;

    private DAOFactory() {}

    public static synchronized DAOFactory getInstance() {
        if (instance == null) instance = new DAOFactory();
        return instance;
    }

    public UserDAO getUserDAO() {
        if (userDAO == null) userDAO = new UserDAOImpl();
        return userDAO;
    }
    public MovieDAO getMovieDAO() {
        if (movieDAO == null) movieDAO = new MovieDAOImpl();
        return movieDAO;
    }
    public ShowDAO getShowDAO() {
        if (showDAO == null) showDAO = new ShowDAOImpl();
        return showDAO;
    }
    public BookingDAO getBookingDAO() {
        if (bookingDAO == null) bookingDAO = new BookingDAOImpl();
        return bookingDAO;
    }
    public SeatDAO getSeatDAO() {
        if (seatDAO == null) seatDAO = new SeatDAOImpl();
        return seatDAO;
    }
    public PaymentDAO getPaymentDAO() {
        if (paymentDAO == null) paymentDAO = new PaymentDAOImpl();
        return paymentDAO;
    }
    public CouponDAO getCouponDAO() {
        if (couponDAO == null) couponDAO = new CouponDAOImpl();
        return couponDAO;
    }
    public ReviewDAO getReviewDAO() {
        if (reviewDAO == null) reviewDAO = new ReviewDAOImpl();
        return reviewDAO;
    }
    public OTPDAO getOTPDAO() {
        if (otpDAO == null) otpDAO = new OTPDAOImpl();
        return otpDAO;
    }
    public TokenDAO getTokenDAO() {
        if (tokenDAO == null) tokenDAO = new TokenDAOImpl();
        return tokenDAO;
    }
    public AdminDAO getAdminDAO() {
        if (adminDAO == null) adminDAO = new AdminDAOImpl();
        return adminDAO;
    }
    public TheatreDAO getTheatreDAO() {
        if (theatreDAO == null) theatreDAO = new RemainingDAOImpl.TheatreDAOImpl();
        return theatreDAO;
    }
    public CategoryDAO getCategoryDAO() {
        if (categoryDAO == null) categoryDAO = new RemainingDAOImpl.CategoryDAOImpl();
        return categoryDAO;
    }
    public NotificationDAO getNotificationDAO() {
        if (notificationDAO == null) notificationDAO = new RemainingDAOImpl.NotificationDAOImpl();
        return notificationDAO;
    }
    public WishlistDAO getWishlistDAO() {
        if (wishlistDAO == null) wishlistDAO = new RemainingDAOImpl.WishlistDAOImpl();
        return wishlistDAO;
    }
}
