<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ProjectVault | Home</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: #f5f7fa;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            align-items: center;
        }

        header {
            width: 100%;
            background-color: #1B3C53;
            color: white;
            text-align: center;
            padding: 20px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        header h2 {
            margin: 0;
            font-size: 28px;
            letter-spacing: 1px;
        }

        .container {
            margin-top: 50px;
            text-align: center;
            width: 90%;
            max-width: 400px; /* smaller width for stacked buttons */
        }

        .buttons {
            display: flex;
            flex-direction: column; /* Stack buttons vertically */
            gap: 15px;
            margin-top: 30px;
        }

        .buttons a {
            text-decoration: none;
        }

        .buttons button {
            background-color: #1B3C53;
            color: white;
            border: none;
            padding: 15px 20px;
            font-size: 18px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
            width: 100%;
        }

        .buttons button:hover {
            background-color: #456882;
            transform: scale(1.03);
        }

        footer {
            margin-top: auto;
            width: 100%;
            background-color: #1B3C53;
            color: white;
            text-align: center;
            padding: 12px 0;
        }

        /* Responsive */
        @media (max-width: 500px) {
            .container {
                width: 95%;
            }

            .buttons button {
                font-size: 16px;
                padding: 12px;
            }
        }
    </style>
</head>
<body>

    <header>
        <h2>Welcome to ProjectVault</h2>
    </header>

    <div class="container">
        <div class="buttons">
            <a href="add.jsp"><button>Add Project</button></a>
            <a href="findall"><button>View All Projects</button></a>
            <a href="findbyid.jsp"><button>Find Project by ID</button></a>
            <a href="deletebyid.jsp"><button>Delete Project by ID</button></a>
            <a href="deleteall"><button>Delete All Projects</button></a>
        </div>
    </div>

    <footer>
        © 2025 ProjectVault | Developed by Sakshi Kulkarni
    </footer>

</body>
</html>
