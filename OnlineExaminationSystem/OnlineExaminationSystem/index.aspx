<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="OnlineExaminationSystem.index" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Examination System</title>
    <style>
        *, *::before, *::after {
            box-sizing: border-box;
        }
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Arial, sans-serif;
            scroll-behavior: smooth;
        }
        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            background: #ffdd57;
            color: black;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 40px;
            z-index: 1000;

        }
        .navbar .logo a {
            font-size: 24px;
            font-weight: bold;
            color: black;
            text-decoration: none;
        }
        .navbar .nav-links a {
            color: black;
            text-decoration: none;
            margin: 0 15px;
            font-weight: 500;
        }
        .navbar .nav-links a:hover {
            color: #ffdd57;
        }
        .hero {
            margin-top: 70px; /* to account for fixed navbar */
            width: 100%;
            height: 400px;
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('exam-banner.jpg') center / cover no-repeat;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
            text-align: center;
            padding: 0 20px;
        }
        .hero h1 {
            font-size: 48px;
            line-height: 1.2;
            margin-bottom: 20px;
        }
        .hero p {
            font-size: 20px;
            max-width: 700px;
            margin: 0 auto 30px;
        }
        .hero .btn {
            background: #ffdd57;
            color: #003366;
            text-decoration: none;
            padding: 15px 30px;
            border-radius: 5px;
            font-size: 18px;
            font-weight: bold;
            transition: background 0.3s;
        }
        .hero .btn:hover {
            background: #e6c84d;
        }

        .features {
            padding: 60px 40px;
            background: #f9f9f9;
        }
        .features h2 {
            text-align: center;
            margin-bottom: 50px;
            font-size: 32px;
            color: #003366;
        }
        .feature-cards {
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            justify-content: center;
        }
        .card {
            background: white;
            width: 280px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            overflow: hidden;
            text-align: center;
            padding: 30px 20px;
        }
        .card img {
            max-width: 80px;
            margin-bottom: 20px;
        }
        .card h3 {
            font-size: 22px;
            margin-bottom: 15px;
            color: #003366;
        }
        .card p {
            font-size: 16px;
            color: #555;
            line-height: 1.5;
        }

        .footer {
            background: gray;
            color: white;
            text-align: center;
            padding: 30px 20px;
        }
        .footer p {
            margin: 0;
            font-size: 14px;
        }

        @media (max-width: 768px) {
            .hero h1 { font-size: 36px; }
            .hero p { font-size: 18px; }
            .feature-cards { flex-direction: column; align-items: center; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header class="navbar">
            <div class="logo"><a href="Index.aspx">OnlineExam</a></div>
            <nav class="nav-links">
                <a href="Index.aspx">Home</a>
                <a href="Login.aspx">Login</a>
                <a href="Register.aspx">Register</a>
            </nav>
        </header>

        <section class="hero">
            <div>
                <h1>Welcome to Online Examination System</h1>
                <p>Take exams online, track your performance, and manage everything securely.</p>
                <a href="Login.aspx" class="btn">Get Started</a>
            </div>
        </section>

        <section class="features">
            <h2>Our Features</            ></h2>
            <div class="feature-cards">
                <div class="card">
                    <img src="picture/quiz.png" alt="Quiz Icon" />
                    <h3>Online Exams</h3>
                    <p>Give exams online from anywhere, anytime with secure environment.</p>
                </div>
                <div class="card">
                    <img src="picture/admin.png" alt="Admin Icon" />
                    <h3>Admin Panel</h3>
                    <p>Manage questions, students, and results from a secure dashboard.</p>
                </div>
                <div class="card">
                    <img src="picture/resulta.jpg" alt="Results Icon" />
                    <h3>Result & Analytics</h3>
                    <p>View results, performance reports and analytics for all students.</p>
                </div>
                <div class="card">
                    <img src="picture/mobile.png" alt="Mobile Icon" />
                    <h3>Responsive Design</h3>
                    <p>Works on all devices — desktop, tablet or mobile phone.</p>
                </div>
            </div>
        </section>

        <footer class="footer">
            <p>&copy; 2025 Online Examination System. All rights reserved.</p>
        </footer>
    </form>
</body>
</html>
