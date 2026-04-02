<!DOCTYPE html>
<html>
<head>
    <title>Student Management System</title>
    <style>
        body {
            background-color: linen;
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 50px;
        }
        h1 {
            background-color: black;
            color: white;
            width: 60%;
            margin: 0 auto 30px auto;
            padding: 20px;
            border-radius: 30px;
            font-size: 32px;
        }
        .button-container {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 20px;
        }
        .btn {
            background-color: #4CAF50;
            border: none;
            color: white;
            padding: 15px 30px;
            font-size: 18px;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn:hover {
            background-color: #388e3c;
        }
        .footer {
            margin-top: 40px;
            font-size: 16px;
            color: gray;
        }
    </style>
</head>
<body>
    <h1>Student Management System</h1>
    <div class="button-container">
        <a href="/add"><button class="btn">Add Student</button></a>
        <a href="/view"><button class="btn">View Students</button></a>
        <a href="/update"><button class="btn">Update Student</button></a>
        <a href="/delete"><button class="btn">Delete Student</button></a>
    </div>

    % if msg:
        <h2>{{ msg }}</h2>
    % end

    </body>
</html>
