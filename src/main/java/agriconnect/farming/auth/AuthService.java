package agriconnect.farming.auth;

import java.util.regex.Pattern;

public final class AuthService {
    private static final AuthService INSTANCE = new AuthService();
    private static final int MIN_PASSWORD_LENGTH = 8;
    private static final int MAX_NAME_LENGTH = 200;
    private static final int MAX_EMAIL_LENGTH = 320;
    private static final int MAX_LOCATION_LENGTH = 255;
    private static final int MAX_PHONE_LENGTH = 50;
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");
    private static final Pattern PHONE_PATTERN = Pattern.compile("^[0-9+()\\-\\s]{7,20}$");

    private final UserRepository userRepository = new UserRepository();
    private final PasswordHasher passwordHasher = new PasswordHasher();

    private AuthService() {
    }

    public static AuthService getInstance() {
        return INSTANCE;
    }

    public User register(String fullName, String email, String password, Role role, String location, String phone) {
        String cleanName = requireText(fullName, "Full name is required.");
        String cleanEmail = requireText(email, "Email is required.");
        String cleanPassword = requireText(password, "Password is required.");
        if (role == null) {
            throw new IllegalArgumentException("Account type is required. Please select Farmer or Customer.");
        }
        Role cleanRole = role;

        if (cleanName.length() > MAX_NAME_LENGTH) {
            throw new IllegalArgumentException("Full name must not exceed " + MAX_NAME_LENGTH + " characters.");
        }
        validateEmail(cleanEmail);
        if (cleanPassword.length() < MIN_PASSWORD_LENGTH) {
            throw new IllegalArgumentException("Password must be at least " + MIN_PASSWORD_LENGTH + " characters long.");
        }
        if (userRepository.existsByEmail(User.normalizeEmail(cleanEmail))) {
            throw new IllegalArgumentException("An account with that email already exists. Please use a different email or try logging in.");
        }

        String cleanLocation = normalizeOptional(location, MAX_LOCATION_LENGTH, "Location must not exceed " + MAX_LOCATION_LENGTH + " characters.");
        String cleanPhone = normalizeOptional(phone, MAX_PHONE_LENGTH, "Phone number must not exceed " + MAX_PHONE_LENGTH + " characters.");
        if (cleanPhone != null && !PHONE_PATTERN.matcher(cleanPhone).matches()) {
            throw new IllegalArgumentException("Phone number format is invalid. Use only numbers, +, (), and - characters. Length must be 7-20 characters.");
        }

        User user = new User(cleanName, User.normalizeEmail(cleanEmail), passwordHasher.hash(cleanPassword), cleanRole, cleanLocation, cleanPhone);
        userRepository.save(user);
        return user;
    }

    public User authenticate(String email, String password) {
        String cleanEmail = requireText(email, "Email is required");
        String cleanPassword = requireText(password, "Password is required");
        validateEmail(cleanEmail);
        if (cleanPassword.length() < MIN_PASSWORD_LENGTH) {
            throw new IllegalArgumentException("Invalid email or password");
        }

        User user = userRepository.findByEmail(User.normalizeEmail(cleanEmail))
                .orElseThrow(() -> new IllegalArgumentException("Invalid email or password"));

        if (!passwordHasher.matches(cleanPassword, user.getPasswordHash())) {
            throw new IllegalArgumentException("Invalid email or password");
        }
        return user;
    }

    public User findByEmail(String email) {
        return userRepository.findByEmail(email).orElse(null);
    }

    private String requireText(String value, String message) {
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalArgumentException(message);
        }
        return value.trim();
    }

    private void validateEmail(String value) {
        if (value.length() > MAX_EMAIL_LENGTH) {
            throw new IllegalArgumentException("Email is too long (max " + MAX_EMAIL_LENGTH + " characters).");
        }
        if (!EMAIL_PATTERN.matcher(value).matches()) {
            throw new IllegalArgumentException("Email format is invalid. Email must contain '@' symbol and a domain (e.g., user@example.com).");
        }
    }

    private String normalizeOptional(String value, int maxLength, String errorMessage) {
        if (value == null) {
            return null;
        }
        String trimmed = value.trim();
        if (trimmed.isEmpty()) {
            return null;
        }
        if (trimmed.length() > maxLength) {
            throw new IllegalArgumentException(errorMessage);
        }
        return trimmed;
    }
}


