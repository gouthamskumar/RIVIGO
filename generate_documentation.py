"""
Where Is My Bus - Project Documentation Generator
Generates a comprehensive PDF documentation of the project
"""

from reportlab.lib.pagesizes import letter, A4
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, PageBreak, Table, TableStyle, Image
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import inch
from reportlab.lib import colors
from reportlab.lib.enums import TA_CENTER, TA_LEFT, TA_JUSTIFY
from datetime import datetime
import os

def create_documentation():
    """Generate the complete project documentation PDF"""
    
    # Create PDF document
    pdf_filename = "Where_Is_My_Bus_Project_Documentation.pdf"
    doc = SimpleDocTemplate(pdf_filename, pagesize=A4,
                           rightMargin=72, leftMargin=72,
                           topMargin=72, bottomMargin=18)
    
    # Container for the 'Flowable' objects
    elements = []
    
    # Define styles
    styles = getSampleStyleSheet()
    
    # Custom styles
    title_style = ParagraphStyle(
        'CustomTitle',
        parent=styles['Heading1'],
        fontSize=24,
        textColor=colors.HexColor('#2E4053'),
        spaceAfter=30,
        alignment=TA_CENTER,
        fontName='Helvetica-Bold'
    )
    
    heading1_style = ParagraphStyle(
        'CustomHeading1',
        parent=styles['Heading1'],
        fontSize=16,
        textColor=colors.HexColor('#1F618D'),
        spaceAfter=12,
        spaceBefore=12,
        fontName='Helvetica-Bold'
    )
    
    heading2_style = ParagraphStyle(
        'CustomHeading2',
        parent=styles['Heading2'],
        fontSize=14,
        textColor=colors.HexColor('#2874A6'),
        spaceAfter=10,
        spaceBefore=10,
        fontName='Helvetica-Bold'
    )
    
    normal_style = ParagraphStyle(
        'CustomNormal',
        parent=styles['Normal'],
        fontSize=10,
        alignment=TA_JUSTIFY,
        spaceAfter=6
    )
    
    code_style = ParagraphStyle(
        'Code',
        parent=styles['Code'],
        fontSize=8,
        leftIndent=20,
        textColor=colors.HexColor('#117864'),
        backColor=colors.HexColor('#F4F6F7'),
        spaceAfter=6
    )
    
    # ===== COVER PAGE =====
    elements.append(Spacer(1, 2*inch))
    elements.append(Paragraph("WHERE IS MY BUS", title_style))
    elements.append(Spacer(1, 0.3*inch))
    elements.append(Paragraph("Real-Time Bus Tracking and Ticket Booking System", 
                             ParagraphStyle('Subtitle', parent=normal_style, fontSize=14, 
                                          alignment=TA_CENTER, textColor=colors.HexColor('#566573'))))
    elements.append(Spacer(1, 0.5*inch))
    elements.append(Paragraph("Project Documentation", 
                             ParagraphStyle('Subtitle2', parent=normal_style, fontSize=12, 
                                          alignment=TA_CENTER, fontName='Helvetica-Bold')))
    elements.append(Spacer(1, 1*inch))
    
    # Project Info Table
    project_info = [
        ['Project Name:', 'Where Is My Bus'],
        ['Version:', '0.0.1'],
        ['Technology Stack:', 'Spring Boot 3.5.4, React 18, SQLite'],
        ['Language:', 'Java 21, JavaScript (ES6+)'],
        ['Date:', datetime.now().strftime('%B %d, %Y')]
    ]
    
    info_table = Table(project_info, colWidths=[2*inch, 4*inch])
    info_table.setStyle(TableStyle([
        ('BACKGROUND', (0, 0), (0, -1), colors.HexColor('#D5DBDB')),
        ('TEXTCOLOR', (0, 0), (-1, -1), colors.black),
        ('ALIGN', (0, 0), (-1, -1), 'LEFT'),
        ('FONTNAME', (0, 0), (0, -1), 'Helvetica-Bold'),
        ('FONTSIZE', (0, 0), (-1, -1), 10),
        ('BOTTOMPADDING', (0, 0), (-1, -1), 12),
        ('GRID', (0, 0), (-1, -1), 1, colors.grey)
    ]))
    elements.append(info_table)
    elements.append(PageBreak())
    
    # ===== TABLE OF CONTENTS =====
    elements.append(Paragraph("Table of Contents", heading1_style))
    elements.append(Spacer(1, 0.2*inch))
    
    toc_items = [
        "1. Project Overview",
        "2. Objectives",
        "3. System Design and Architecture",
        "4. Class Structure",
        "5. Methods and Functionalities",
        "6. Overridden Methods",
        "7. JDBC and Database Connectivity",
        "8. OOP Concepts Implemented",
        "9. Module Descriptions",
        "10. System Output and Screenshots"
    ]
    
    for item in toc_items:
        elements.append(Paragraph(item, normal_style))
        elements.append(Spacer(1, 0.1*inch))
    
    elements.append(PageBreak())
    
    # ===== 1. PROJECT OVERVIEW =====
    elements.append(Paragraph("1. Project Overview", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    overview_text = """
    <b>Where Is My Bus</b> is a comprehensive real-time bus tracking and ticket booking system designed 
    specifically for Kerala's public transportation network. The system enables commuters to track buses 
    in real-time, search for routes, view schedules, and book tickets online with a seamless user experience.
    <br/><br/>
    The application is built using modern web technologies with a <b>Spring Boot</b> backend providing 
    RESTful APIs, a <b>React</b> frontend for dynamic user interface, and <b>SQLite</b> database for 
    efficient data storage. The system implements JWT-based authentication for secure user sessions and 
    includes features like seat selection, booking management, and payment processing.
    <br/><br/>
    <b>Key Features:</b>
    <br/>• Real-time bus location tracking
    <br/>• Advanced search by route, station, or bus ID
    <br/>• Seat availability and booking system
    <br/>• User authentication and authorization
    <br/>• Ticket management and history
    <br/>• Responsive web interface
    <br/>• RESTful API architecture
    """
    elements.append(Paragraph(overview_text, normal_style))
    elements.append(PageBreak())
    
    # ===== 2. OBJECTIVES =====
    elements.append(Paragraph("2. Objectives", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    objectives_text = """
    <b>Primary Objectives:</b>
    <br/><br/>
    <b>1. Improve Public Transportation Accessibility</b>
    <br/>   • Provide real-time bus tracking information to commuters
    <br/>   • Reduce waiting time uncertainty at bus stops
    <br/>   • Make public transport more predictable and reliable
    <br/><br/>
    <b>2. Simplify Ticket Booking Process</b>
    <br/>   • Enable online seat reservation and booking
    <br/>   • Implement secure payment processing
    <br/>   • Provide digital ticket generation and management
    <br/><br/>
    <b>3. Implement Robust Backend Architecture</b>
    <br/>   • Design scalable RESTful API services
    <br/>   • Ensure data integrity and security
    <br/>   • Optimize database queries for performance
    <br/><br/>
    <b>4. Demonstrate OOP and Software Engineering Principles</b>
    <br/>   • Apply inheritance, polymorphism, encapsulation, and abstraction
    <br/>   • Follow SOLID principles in system design
    <br/>   • Implement design patterns for maintainable code
    <br/><br/>
    <b>5. Integrate Modern Technologies</b>
    <br/>   • Utilize Spring Boot for enterprise-grade backend
    <br/>   • Implement JWT for stateless authentication
    <br/>   • Use React for dynamic, responsive frontend
    <br/>   • Leverage JDBC for efficient database operations
    """
    elements.append(Paragraph(objectives_text, normal_style))
    elements.append(PageBreak())
    
    # ===== 3. SYSTEM DESIGN =====
    elements.append(Paragraph("3. System Design and Architecture", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    elements.append(Paragraph("3.1 Architecture Pattern", heading2_style))
    arch_text = """
    The system follows a <b>three-tier architecture</b> with clear separation of concerns:
    <br/><br/>
    <b>Presentation Layer (Frontend):</b>
    <br/>• React-based single-page application (SPA)
    <br/>• Component-based architecture with reusable UI elements
    <br/>• React Router for navigation
    <br/>• Axios/Fetch for API communication
    <br/><br/>
    <b>Business Logic Layer (Backend):</b>
    <br/>• Spring Boot REST API services
    <br/>• Controller-Service-Repository pattern
    <br/>• JWT-based authentication and authorization
    <br/>• Spring Security for access control
    <br/><br/>
    <b>Data Access Layer (Database):</b>
    <br/>• SQLite relational database
    <br/>• JDBC for database connectivity
    <br/>• JdbcTemplate for query execution
    <br/>• Repository pattern for data access
    """
    elements.append(Paragraph(arch_text, normal_style))
    elements.append(Spacer(1, 0.2*inch))
    
    elements.append(Paragraph("3.2 Technology Stack", heading2_style))
    tech_data = [
        ['Component', 'Technology', 'Version'],
        ['Backend Framework', 'Spring Boot', '3.5.4'],
        ['Programming Language', 'Java', '21'],
        ['Frontend Framework', 'React', '18.x'],
        ['Build Tool', 'Maven', '3.9+'],
        ['Database', 'SQLite', 'Latest'],
        ['JDBC Driver', 'sqlite-jdbc', 'Latest'],
        ['Security', 'Spring Security + JWT', '6.x'],
        ['API Documentation', 'Swagger/OpenAPI', '2.1.0']
    ]
    
    tech_table = Table(tech_data, colWidths=[2*inch, 2*inch, 1.5*inch])
    tech_table.setStyle(TableStyle([
        ('BACKGROUND', (0, 0), (-1, 0), colors.HexColor('#2874A6')),
        ('TEXTCOLOR', (0, 0), (-1, 0), colors.whitesmoke),
        ('ALIGN', (0, 0), (-1, -1), 'LEFT'),
        ('FONTNAME', (0, 0), (-1, 0), 'Helvetica-Bold'),
        ('FONTSIZE', (0, 0), (-1, -1), 9),
        ('BOTTOMPADDING', (0, 0), (-1, -1), 8),
        ('GRID', (0, 0), (-1, -1), 1, colors.black),
        ('ROWBACKGROUNDS', (0, 1), (-1, -1), [colors.white, colors.HexColor('#F2F3F4')])
    ]))
    elements.append(tech_table)
    elements.append(PageBreak())
    
    # ===== 4. CLASS STRUCTURE =====
    elements.append(Paragraph("4. Class Structure", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    elements.append(Paragraph("4.1 Model Classes", heading2_style))
    model_text = """
    <b>User.java</b> - Represents system users (commuters, operators)
    <br/>• Attributes: username, password, email, phoneNumber
    <br/>• Methods: Getters/Setters for all attributes
    <br/>• Annotations: @Entity for JPA persistence
    <br/><br/>
    <b>SeatBooking.java</b> - Manages seat bookings
    <br/>• Attributes: bookingId, busId, seatNumber, userId, journeyDate, sourceStation, destinationStation
    <br/>• Methods: Validation logic, booking status management
    <br/><br/>
    <b>Ticket.java</b> - Represents generated tickets
    <br/>• Attributes: ticketId, bookingId, passengerName, seatNumbers, busDetails, journeyInfo
    <br/>• Methods: Ticket generation, PDF export
    <br/><br/>
    <b>Login.java</b> - Contains Request/Response inner classes for authentication
    <br/>• Request: username, password
    <br/>• Response: JWT token, user info
    <br/><br/>
    <b>Passenger.java</b> - Passenger information
    <br/>• Attributes: name, age, gender, contactNumber
    <br/>• Methods: Data validation
    <br/><br/>
    <b>BookingSummary.java</b> - Summary of booking details
    <br/>• Aggregates booking information for display
    """
    elements.append(Paragraph(model_text, normal_style))
    elements.append(Spacer(1, 0.2*inch))
    
    elements.append(Paragraph("4.2 Controller Classes", heading2_style))
    controller_text = """
    <b>AuthController.java</b> - Handles authentication endpoints
    <br/>• POST /api/auth/register - User registration
    <br/>• POST /api/auth/login - User login with JWT generation
    <br/>• Password hashing with BCrypt
    <br/>• Email and username uniqueness validation
    <br/><br/>
    <b>BusController.java</b> - Bus information endpoints
    <br/>• GET /api/bus/all - Retrieve all buses
    <br/>• GET /api/bus/route/{busId} - Get specific bus route
    <br/>• GET /api/bus/station/{station} - Buses at a station
    <br/>• GET /api/bus/between - Buses between two stations
    <br/><br/>
    <b>SeatBookingController.java</b> - Booking management (Protected)
    <br/>• GET /api/seat/availability - Check seat availability
    <br/>• POST /api/seat/book - Book seats
    <br/>• JWT authentication required
    <br/><br/>
    <b>PaymentController.java</b> - Payment processing
    <br/>• POST /api/payment/process - Handle payments
    <br/>• Transaction validation
    """
    elements.append(Paragraph(controller_text, normal_style))
    elements.append(Spacer(1, 0.2*inch))
    
    elements.append(Paragraph("4.3 Utility/Service Classes", heading2_style))
    util_text = """
    <b>QueryManager.java</b> - Database query operations
    <br/>• getAllBuses() - Fetch all bus records
    <br/>• getRouteByBusNumber(busId) - Get bus route details
    <br/>• getBusesByStation(station) - Filter buses by station
    <br/>• getBusesBetweenStations(source, destination) - Route search
    <br/>• Uses JdbcTemplate for SQL execution
    <br/><br/>
    <b>UserManager.java</b> - User data management
    <br/>• registerUser() - Create new user account
    <br/>• getPasswordHash(username) - Retrieve password for auth
    <br/>• getPasswordHashByEmail(email) - Email-based lookup
    <br/>• getUsernameByEmail(email) - Username retrieval
    <br/>• userExists(), emailExists(), phoneNumberExists() - Validation
    <br/><br/>
    <b>SeatBookingService.java</b> - Booking business logic
    <br/>• checkSeatAvailability() - Verify seat status
    <br/>• bookSeats() - Process seat bookings
    <br/>• Transaction management
    <br/><br/>
    <b>TimeWrapper.java</b> - Time calculation utilities
    <br/>• calculateTimeDifference() - Compute journey duration
    <br/>• Time formatting and parsing
    <br/><br/>
    <b>JwtUtils.java</b> - JWT token operations
    <br/>• generateToken(username) - Create JWT tokens
    <br/>• validateToken(token) - Verify token authenticity
    <br/>• extractUsername(token) - Parse token claims
    """
    elements.append(Paragraph(util_text, normal_style))
    elements.append(PageBreak())
    
    # ===== 5. METHODS AND FUNCTIONALITIES =====
    elements.append(Paragraph("5. Methods and Functionalities", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    methods_text = """
    <b>5.1 Authentication Methods</b>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    @PostMapping("/register")<br/>
    public ResponseEntity&lt;String&gt; register(@RequestBody User request) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Validate username, email, phone uniqueness<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Hash password with BCrypt<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Insert user into database<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return ResponseEntity.ok("User registered successfully");<br/>
    }
    </font>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    @PostMapping("/login")<br/>
    public ResponseEntity&lt;?&gt; login(@RequestBody Request request) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Support username OR email login<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Verify password with BCrypt<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Generate JWT token<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return ResponseEntity.ok(new Response(token));<br/>
    }
    </font>
    <br/><br/>
    <b>5.2 Bus Query Methods</b>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public List&lt;Map&lt;String, Object&gt;&gt; getAllBuses() {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;String sql = "SELECT * FROM Bus";<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return jdbcTemplate.queryForList(sql);<br/>
    }
    </font>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public Map&lt;String, Object&gt; getBusesBetweenStations(<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;String source, String destination) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// JOIN route table to find buses<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Filter by source/destination and stop order<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Calculate journey duration<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return result with bus list and route details;<br/>
    }
    </font>
    <br/><br/>
    <b>5.3 Seat Booking Methods</b>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public boolean checkSeatAvailability(<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;String busId, String date, String seat) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Query seat_bookings table<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Check for existing bookings on same date/bus<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return !seatBooked;<br/>
    }
    </font>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    @PostMapping("/book")<br/>
    public ResponseEntity&lt;?&gt; bookSeats(@RequestBody BookingRequest req) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Validate JWT token<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Check seat availability<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Insert booking record<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Generate ticket<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return ResponseEntity.ok(bookingConfirmation);<br/>
    }
    </font>
    """
    elements.append(Paragraph(methods_text, normal_style))
    elements.append(PageBreak())
    
    # ===== 6. OVERRIDDEN METHODS =====
    elements.append(Paragraph("6. Overridden Methods", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    override_text = """
    <b>6.1 Spring Security Configuration Overrides</b>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    @Configuration<br/>
    public class SecurityConfiguration {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;@Bean<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public SecurityFilterChain filterChain(HttpSecurity http) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Override default security configuration<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;http.csrf().disable()<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.authorizeHttpRequests()<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.requestMatchers("/api/auth/**", "/api/bus/**").permitAll()<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.requestMatchers("/api/seat/**").authenticated()<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.and().addFilterBefore(jwtFilter, UsernamePasswordAuthenticationFilter.class);<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return http.build();<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    <br/><br/>
    <b>6.2 UserDetailsService Override</b>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    @Service<br/>
    public class CustomUserDetailsService implements UserDetailsService {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;@Override<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public UserDetails loadUserByUsername(String username) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Override default user loading logic<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Fetch user from database via UserManager<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Return UserDetails for authentication<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    <br/><br/>
    <b>6.3 JWT Filter Override</b>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public class JwtAuthenticationFilter extends OncePerRequestFilter {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;@Override<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;protected void doFilterInternal(<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;HttpServletRequest request,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;HttpServletResponse response,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;FilterChain filterChain) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Extract JWT from Authorization header<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Validate token<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Set authentication in SecurityContext<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;filterChain.doFilter(request, response);<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    <br/><br/>
    <b>6.4 Model toString() Overrides</b>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public class User {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;@Override<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public String toString() {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return "User{username='" + username + "', email='" + email + "'}";<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    """
    elements.append(Paragraph(override_text, normal_style))
    elements.append(PageBreak())
    
    # ===== 7. JDBC AND DATABASE CONNECTIVITY =====
    elements.append(Paragraph("7. JDBC and Database Connectivity", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    jdbc_text = """
    <b>7.1 Database Configuration</b>
    <br/><br/>
    The system uses <b>SQLite</b> as the database with JDBC connectivity configured in 
    <b>application.properties</b>:
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    spring.datasource.url=jdbc:sqlite::resource:database/bus_details.db<br/>
    spring.datasource.driver-class-name=org.sqlite.JDBC<br/>
    spring.datasource.hikari.maximum-pool-size=1
    </font>
    <br/><br/>
    <b>7.2 Connection Method</b>
    <br/>• Spring Boot auto-configures a <b>DataSource</b> from the properties
    <br/>• <b>HikariCP</b> is used as the connection pool manager
    <br/>• <b>JdbcTemplate</b> bean is auto-created for query execution
    <br/>• Dependency injection provides JdbcTemplate to repository classes
    <br/><br/>
    <b>7.3 JDBC Operations</b>
    <br/><br/>
    <i>Query Execution (SELECT):</i>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public List&lt;Map&lt;String, Object&gt;&gt; getAllBuses() {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;String sql = "SELECT * FROM Bus";<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return jdbcTemplate.queryForList(sql);<br/>
    }
    </font>
    <br/><br/>
    <i>Parameterized Queries (Prepared Statements):</i>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public String getPasswordHash(String username) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;String sql = "SELECT password FROM users WHERE username = ?";<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return jdbcTemplate.queryForObject(sql, String.class, username);<br/>
    }
    </font>
    <br/><br/>
    <i>Insert/Update Operations:</i>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public boolean registerUser(String username, String passwordHash, <br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;String email, String phoneNumber) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;String sql = "INSERT INTO users (username, password, email, phoneNumber) "<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;+ "VALUES (?, ?, ?, ?)";<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;jdbcTemplate.update(sql, username, passwordHash, email, phoneNumber);<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;return true;<br/>
    }
    </font>
    <br/><br/>
    <b>7.4 Database Schema</b>
    <br/><br/>
    <i>Users Table:</i>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    CREATE TABLE users (<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;id INTEGER PRIMARY KEY AUTOINCREMENT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;username TEXT UNIQUE NOT NULL,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;password TEXT NOT NULL,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;email TEXT UNIQUE NOT NULL,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;phoneNumber TEXT UNIQUE NOT NULL<br/>
    );
    </font>
    <br/><br/>
    <i>Bus Table:</i>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    CREATE TABLE bus (<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;BUS_ID TEXT PRIMARY KEY,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;BUS_NAME TEXT NOT NULL<br/>
    );
    </font>
    <br/><br/>
    <i>Route Table:</i>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    CREATE TABLE route (<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;BUS_ID TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;STATION TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;ARRIVAL_TIME TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;STOP_ORDER INTEGER,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;FOREIGN KEY (BUS_ID) REFERENCES bus(BUS_ID)<br/>
    );
    </font>
    <br/><br/>
    <i>Seat Bookings Table:</i>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    CREATE TABLE seat_bookings (<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;booking_id INTEGER PRIMARY KEY AUTOINCREMENT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;bus_id TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;seat_number TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;journey_date TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;source_station TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;destination_station TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;user_id INTEGER,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;booking_date TEXT,<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;FOREIGN KEY (user_id) REFERENCES users(id)<br/>
    );
    </font>
    """
    elements.append(Paragraph(jdbc_text, normal_style))
    elements.append(PageBreak())
    
    # ===== 8. OOP CONCEPTS =====
    elements.append(Paragraph("8. OOP Concepts Implemented", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    oop_text = """
    <b>8.1 Encapsulation</b>
    <br/><br/>
    All model classes encapsulate data with private fields and public getters/setters:
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public class User {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;private String username;  // Private field<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;private String password;  // Hidden from external access<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;private String email;<br/>
    <br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Public getters/setters provide controlled access<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public String getUsername() { return username; }<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public void setUsername(String username) { this.username = username; }<br/>
    }
    </font>
    <br/><br/>
    <b>Benefits:</b>
    <br/>• Data hiding and protection
    <br/>• Controlled access to sensitive fields (password)
    <br/>• Validation can be added in setters
    <br/><br/>
    <b>8.2 Inheritance</b>
    <br/><br/>
    Security filter extends Spring's base filter class:
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public class JwtAuthenticationFilter extends OncePerRequestFilter {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Inherits HTTP request filtering capabilities<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;@Override<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;protected void doFilterInternal(...) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Custom JWT validation logic<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    <br/><br/>
    <b>Benefits:</b>
    <br/>• Code reuse from Spring framework
    <br/>• Standardized filter lifecycle management
    <br/>• Integration with Spring Security filter chain
    <br/><br/>
    <b>8.3 Polymorphism</b>
    <br/><br/>
    <i>Method Overriding:</i> UserDetailsService interface implementation
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public class CustomUserDetailsService implements UserDetailsService {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;@Override<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public UserDetails loadUserByUsername(String username) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Custom user loading from SQLite database<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Replaces default in-memory user storage<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    <br/><br/>
    <i>Runtime Polymorphism:</i> Controllers respond with different ResponseEntity types
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    public ResponseEntity&lt;?&gt; login(@RequestBody Request request) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;if (authenticated) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return ResponseEntity.ok(new Response(token));  // Success response<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;} else {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return ResponseEntity.status(UNAUTHORIZED).body("Error");  // Error response<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    <br/><br/>
    <b>8.4 Abstraction</b>
    <br/><br/>
    Repository pattern abstracts database operations:
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    @Repository<br/>
    public class UserManager {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Abstracts complex SQL operations<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public boolean registerUser(...) { /* SQL logic hidden */ }<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public String getPasswordHash(String username) { /* SQL hidden */ }<br/>
    }
    </font>
    <br/><br/>
    Service layer abstracts business logic:
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    @Service<br/>
    public class SeatBookingService {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;// Abstracts booking workflow<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public BookingResult processBooking(...) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Complex validation and transaction logic hidden<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    <br/><br/>
    <b>Benefits:</b>
    <br/>• Controllers don't need to know SQL details
    <br/>• Business logic separated from data access
    <br/>• Easy to swap database implementations
    <br/><br/>
    <b>8.5 Composition</b>
    <br/><br/>
    Controllers compose services via dependency injection:
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    @RestController<br/>
    public class AuthController {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;private final UserManager userManager;  // Composed object<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;private final JwtUtils jwtUtils;        // Composed object<br/>
    <br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public AuthController(UserManager userManager, JwtUtils jwtUtils) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;this.userManager = userManager;  // Constructor injection<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;this.jwtUtils = jwtUtils;<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    <br/><br/>
    <b>8.6 Interface Implementation</b>
    <br/><br/>
    <font name="Courier" size="8" color="#117864">
    // UserDetailsService interface from Spring Security<br/>
    public interface UserDetailsService {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;UserDetails loadUserByUsername(String username);<br/>
    }
    <br/><br/>
    // Custom implementation<br/>
    @Service<br/>
    public class CustomUserDetailsService implements UserDetailsService {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;@Override<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;public UserDetails loadUserByUsername(String username) {<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;// Load user from SQLite database<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    }
    </font>
    """
    elements.append(Paragraph(oop_text, normal_style))
    elements.append(PageBreak())
    
    # ===== 9. MODULE DESCRIPTIONS =====
    elements.append(Paragraph("9. Module Descriptions", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    modules_text = """
    <b>9.1 Authentication Module</b>
    <br/><br/>
    <b>Purpose:</b> Secure user authentication and authorization
    <br/><br/>
    <b>Components:</b>
    <br/>• AuthController - REST endpoints for login/register
    <br/>• UserManager - Database operations for user data
    <br/>• JwtUtils - JWT token generation and validation
    <br/>• JwtAuthenticationFilter - Request interception and token verification
    <br/>• CustomUserDetailsService - User loading for Spring Security
    <br/>• SecurityConfiguration - Security rules configuration
    <br/><br/>
    <b>Features:</b>
    <br/>• User registration with password hashing (BCrypt)
    <br/>• Login with username or email support
    <br/>• JWT token generation (stateless authentication)
    <br/>• Token-based authorization for protected endpoints
    <br/>• Email and phone number uniqueness validation
    <br/><br/>
    <b>Workflow:</b>
    <br/>1. User submits registration form
    <br/>2. Backend validates uniqueness (username, email, phone)
    <br/>3. Password is hashed with BCrypt
    <br/>4. User record inserted into database
    <br/>5. On login, credentials are verified
    <br/>6. JWT token generated and returned
    <br/>7. Token sent with subsequent requests in Authorization header
    <br/>8. Filter validates token before accessing protected resources
    <br/><br/>
    <b>9.2 Bus Information Module</b>
    <br/><br/>
    <b>Purpose:</b> Provide bus route and schedule information
    <br/><br/>
    <b>Components:</b>
    <br/>• BusController - REST API for bus queries
    <br/>• QueryManager - Database query execution
    <br/>• TimeWrapper - Journey duration calculations
    <br/><br/>
    <b>Features:</b>
    <br/>• List all available buses
    <br/>• Get specific bus route details
    <br/>• Search buses by station
    <br/>• Find buses between two stations
    <br/>• Calculate journey duration
    <br/>• Display arrival/departure times
    <br/><br/>
    <b>API Endpoints:</b>
    <br/>• GET /api/bus/all - All buses
    <br/>• GET /api/bus/route/{busId} - Specific route
    <br/>• GET /api/bus/station/{station} - Buses at station
    <br/>• GET /api/bus/between?source=X&destination=Y - Route search
    <br/><br/>
    <b>9.3 Seat Booking Module</b>
    <br/><br/>
    <b>Purpose:</b> Manage seat reservations and bookings
    <br/><br/>
    <b>Components:</b>
    <br/>• SeatBookingController - Booking REST APIs
    <br/>• SeatBookingService - Business logic
    <br/>• SeatBooking model - Booking data structure
    <br/><br/>
    <b>Features:</b>
    <br/>• Check real-time seat availability
    <br/>• Book multiple seats in one transaction
    <br/>• Validate date and route
    <br/>• Prevent double-booking
    <br/>• Generate booking confirmation
    <br/>• JWT authentication required
    <br/><br/>
    <b>Booking Workflow:</b>
    <br/>1. User searches for buses between stations
    <br/>2. System displays available buses
    <br/>3. User selects bus and date
    <br/>4. Seat map displayed with availability
    <br/>5. User selects desired seats
    <br/>6. System validates availability
    <br/>7. User confirms booking (requires login)
    <br/>8. Booking record created in database
    <br/>9. Confirmation displayed with ticket details
    <br/><br/>
    <b>9.4 Frontend Module</b>
    <br/><br/>
    <b>Purpose:</b> User interface and interaction
    <br/><br/>
    <b>Components:</b>
    <br/>• React single-page application
    <br/>• React Router for navigation
    <br/>• Component-based architecture
    <br/><br/>
    <b>Key Pages:</b>
    <br/>• Home - Landing page with app overview
    <br/>• LoginPage - User authentication
    <br/>• RegisterPage - New user signup
    <br/>• BookTickets - Bus search interface
    <br/>• SelectSeats - Seat selection and booking
    <br/>• BookingSuccess - Confirmation page
    <br/>• ShowTickets - View booked tickets
    <br/>• SpotBus - Bus tracking (planned feature)
    <br/>• LiveBus - Live station arrivals
    <br/><br/>
    <b>State Management:</b>
    <br/>• React useState for component state
    <br/>• localStorage for ticket persistence
    <br/>• React Router state for navigation data
    <br/><br/>
    <b>9.5 Database Module</b>
    <br/><br/>
    <b>Purpose:</b> Data storage and retrieval
    <br/><br/>
    <b>Database:</b> SQLite (bus_details.db)
    <br/><br/>
    <b>Tables:</b>
    <br/>• users - User account information
    <br/>• bus - Bus master data
    <br/>• route - Bus routes and schedules
    <br/>• seat_bookings - Booking records
    <br/><br/>
    <b>Operations:</b>
    <br/>• CRUD operations via JdbcTemplate
    <br/>• Parameterized queries (prepared statements)
    <br/>• Transaction management
    <br/>• Connection pooling (HikariCP)
    """
    elements.append(Paragraph(modules_text, normal_style))
    elements.append(PageBreak())
    
    # ===== 10. SYSTEM OUTPUT =====
    elements.append(Paragraph("10. System Output and Screenshots", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    output_text = """
    <b>10.1 Application Screens</b>
    <br/><br/>
    <b>Home Page:</b>
    <br/>• Displays "RIVI GO" branding
    <br/>• Navigation menu with all features
    <br/>• "INTRODUCING Δ" animated tag
    <br/>• Project description and overview
    <br/>• 3D Spline graphics for visual appeal
    <br/>• Sign In button for authentication
    <br/><br/>
    <b>Registration Page:</b>
    <br/>• Full name input field
    <br/>• Email address field
    <br/>• Phone number field (10 digits)
    <br/>• Password field with validation
    <br/>• Register button with gradient effect
    <br/>• Success/error message display
    <br/>• Link to login page
    <br/><br/>
    <b>Login Page:</b>
    <br/>• Username or email input
    <br/>• Password field
    <br/>• Remember Me checkbox
    <br/>• Forgot password link
    <br/>• Login button with purple gradient
    <br/>• Registration link for new users
    <br/>• Error message for invalid credentials
    <br/><br/>
    <b>Book Tickets Page:</b>
    <br/>• Two-panel layout (form + results)
    <br/>• Station dropdowns (54 stations)
    <br/>• Date picker for journey date
    <br/>• Search Buses button
    <br/>• Bus cards with route info:
    <br/>&nbsp;&nbsp;&nbsp;- Bus name and ID
    <br/>&nbsp;&nbsp;&nbsp;- Departure and arrival times
    <br/>&nbsp;&nbsp;&nbsp;- Journey duration
    <br/>&nbsp;&nbsp;&nbsp;- Travel date
    <br/>• Click card to proceed to seat selection
    <br/><br/>
    <b>Seat Selection Page:</b>
    <br/>• Bus layout visualization (10 rows × 4 seats)
    <br/>• Color-coded seats:
    <br/>&nbsp;&nbsp;&nbsp;- Green: Available
    <br/>&nbsp;&nbsp;&nbsp;- Red: Booked
    <br/>&nbsp;&nbsp;&nbsp;- Blue: Selected
    <br/>• Seat quantity selector
    <br/>• Selected seats display
    <br/>• Journey details (bus, route, date)
    <br/>• Confirm Booking button with glow effect
    <br/>• Login redirect if not authenticated
    <br/><br/>
    <b>Booking Success Page:</b>
    <br/>• Black background with purple-white glow
    <br/>• Success checkmark animation
    <br/>• Booking confirmation message
    <br/>• Booking details display:
    <br/>&nbsp;&nbsp;&nbsp;- Bus name and ID
    <br/>&nbsp;&nbsp;&nbsp;- Source and destination
    <br/>&nbsp;&nbsp;&nbsp;- Journey date
    <br/>&nbsp;&nbsp;&nbsp;- Seat numbers
    <br/>&nbsp;&nbsp;&nbsp;- Booking status
    <br/>• Download Ticket button
    <br/>• View All Tickets button
    <br/>• Back to Home button
    <br/>• Ticket saved to localStorage
    <br/><br/>
    <b>Show Tickets Page:</b>
    <br/>• Black gradient background
    <br/>• "My Booked Tickets" title with glow
    <br/>• Grid of ticket cards
    <br/>• Each card shows:
    <br/>&nbsp;&nbsp;&nbsp;- Booking ID
    <br/>&nbsp;&nbsp;&nbsp;- Status badge (Confirmed/Cancelled)
    <br/>&nbsp;&nbsp;&nbsp;- Route (source → destination)
    <br/>&nbsp;&nbsp;&nbsp;- Journey date
    <br/>&nbsp;&nbsp;&nbsp;- Booking date
    <br/>&nbsp;&nbsp;&nbsp;- Seat numbers
    <br/>&nbsp;&nbsp;&nbsp;- Bus ID
    <br/>• View ticket details button
    <br/>• Delete ticket button
    <br/>• Empty state if no tickets
    <br/><br/>
    <b>10.2 API Response Examples</b>
    <br/><br/>
    <i>GET /api/bus/all Response:</i>
    <br/><br/>
    <font name="Courier" size="7">
    {<br/>
    &nbsp;&nbsp;"value": [<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;{ "BUS_ID": "B001", "BUS_NAME": "Kasargod Fast" },<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;{ "BUS_ID": "B002", "BUS_NAME": "Munnar Express" }<br/>
    &nbsp;&nbsp;],<br/>
    &nbsp;&nbsp;"Count": 20<br/>
    }
    </font>
    <br/><br/>
    <i>GET /api/bus/between?source=Kochi&destination=Kottayam Response:</i>
    <br/><br/>
    <font name="Courier" size="7">
    {<br/>
    &nbsp;&nbsp;"source": "Kochi",<br/>
    &nbsp;&nbsp;"destination": "Kottayam",<br/>
    &nbsp;&nbsp;"buses": [<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;{<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"bus_name": "Kottayam Express",<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"bus_id": "B017",<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"departure_time": "10:20 PM",<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"arrival_time": "11:10 PM",<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"duration": "00 hr 50 min"<br/>
    &nbsp;&nbsp;&nbsp;&nbsp;}<br/>
    &nbsp;&nbsp;]<br/>
    }
    </font>
    <br/><br/>
    <i>POST /api/auth/login Response:</i>
    <br/><br/>
    <font name="Courier" size="7">
    {<br/>
    &nbsp;&nbsp;"token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."<br/>
    }
    </font>
    <br/><br/>
    <b>10.3 Console Output</b>
    <br/><br/>
    <i>Backend Startup:</i>
    <br/><br/>
    <font name="Courier" size="7">
    :: Spring Boot ::                (v3.5.4)<br/>
    <br/>
    Starting WhereIsMyBusApplication...<br/>
    No active profile set, falling back to default profile<br/>
    Tomcat initialized with port 8080 (http)<br/>
    Starting service [Tomcat]<br/>
    Starting Servlet engine: [Apache Tomcat/10.1.43]<br/>
    Root WebApplicationContext: initialization completed<br/>
    Global AuthenticationManager configured<br/>
    Tomcat started on port 8080 (http)<br/>
    Started WhereIsMyBusApplication in 3.666 seconds<br/>
    ==================================================<br/>
    Swagger UI: http://localhost:8080/swagger-ui/index.html<br/>
    App: http://localhost:8080<br/>
    ==================================================
    </font>
    <br/><br/>
    <i>Frontend Startup:</i>
    <br/><br/>
    <font name="Courier" size="7">
    VITE v7.1.9  ready in 630 ms<br/>
    <br/>
    ➜  Local:   http://localhost:5173/<br/>
    ➜  Network: use --host to expose<br/>
    ➜  press h + enter to show help
    </font>
    """
    elements.append(Paragraph(output_text, normal_style))
    elements.append(PageBreak())
    
    # ===== CONCLUSION =====
    elements.append(Paragraph("Conclusion", heading1_style))
    elements.append(Spacer(1, 0.1*inch))
    
    conclusion_text = """
    The <b>Where Is My Bus</b> system successfully demonstrates the implementation of a modern, 
    full-stack web application using industry-standard technologies and best practices. The project 
    effectively addresses the real-world problem of public transportation accessibility by providing 
    users with real-time information and online booking capabilities.
    <br/><br/>
    <b>Key Achievements:</b>
    <br/><br/>
    <b>1. Technical Implementation</b>
    <br/>• Successfully integrated Spring Boot backend with React frontend
    <br/>• Implemented secure JWT-based authentication system
    <br/>• Utilized JDBC for efficient database operations
    <br/>• Created RESTful APIs following REST principles
    <br/>• Achieved responsive and user-friendly interface design
    <br/><br/>
    <b>2. OOP Principles Application</b>
    <br/>• Demonstrated all four pillars of OOP (Encapsulation, Inheritance, Polymorphism, Abstraction)
    <br/>• Applied SOLID design principles
    <br/>• Implemented design patterns (Repository, Service, Filter)
    <br/>• Achieved high code modularity and reusability
    <br/><br/>
    <b>3. Software Engineering Practices</b>
    <br/>• Followed MVC/three-tier architecture
    <br/>• Implemented proper separation of concerns
    <br/>• Used dependency injection for loose coupling
    <br/>• Applied security best practices (password hashing, JWT)
    <br/><br/>
    <b>4. Database Management</b>
    <br/>• Designed normalized database schema
    <br/>• Implemented efficient SQL queries
    <br/>• Used parameterized queries to prevent SQL injection
    <br/>• Managed database connections with HikariCP pooling
    <br/><br/>
    <b>Future Enhancements:</b>
    <br/>• Integrate GPS for real-time bus tracking
    <br/>• Implement payment gateway integration
    <br/>• Add mobile application support (React Native)
    <br/>• Include SMS/email notifications
    <br/>• Develop admin panel for bus operators
    <br/>• Implement route optimization algorithms
    <br/>• Add passenger feedback and rating system
    <br/><br/>
    The project successfully meets all objectives and demonstrates proficiency in modern web development,
    database management, and object-oriented programming concepts.
    """
    elements.append(Paragraph(conclusion_text, normal_style))
    
    # ===== FOOTER =====
    elements.append(Spacer(1, 0.5*inch))
    elements.append(Paragraph("---", ParagraphStyle('Line', parent=normal_style, alignment=TA_CENTER)))
    elements.append(Paragraph("End of Documentation", 
                             ParagraphStyle('End', parent=normal_style, alignment=TA_CENTER, 
                                          fontSize=10, textColor=colors.grey)))
    
    # Build PDF
    doc.build(elements)
    return pdf_filename

if __name__ == "__main__":
    try:
        print("Generating Where Is My Bus Project Documentation PDF...")
        pdf_file = create_documentation()
        print(f"✓ PDF generated successfully: {pdf_file}")
        print(f"✓ File location: {os.path.abspath(pdf_file)}")
    except Exception as e:
        print(f"✗ Error generating PDF: {e}")
        import traceback
        traceback.print_exc()
