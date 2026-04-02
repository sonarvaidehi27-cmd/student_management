<!DOCTYPE html>
<html>
<head>
    <title>Update Student</title>
    <style>
        body {
            background-color: #f3e5f5;
            font-family: Arial;
            text-align: center;
            padding-top: 40px;
        }
        h2 {
            font-size: 30px;
        }
        form {
            display: inline-block;
            text-align: left;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 10px gray;
        }
        input {
            display: block;
            margin: 10px 0;
            padding: 10px;
            width: 300px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        .btn {
            width: 140px;
            background-color: #4CAF50;
            color: white;
            border: none;
            margin: 10px 5px;
            padding: 10px;
            border-radius: 8px;
            font-size: 16px;
        }
        .btn:hover {
            background-color: #388e3c;
        }
    </style>
</head>
<body>
    <h2>Update Student</h2>
    <form method="POST">
        <input name="rno" placeholder="Enter Roll No" required>
        <input name="name" placeholder="Enter Name" required>
        <input name="s1" placeholder="Enter Subject 1 Marks" required>
        <input name="s2" placeholder="Enter Subject 2 Marks" required>
        <input name="s3" placeholder="Enter Subject 3 Marks" required>
        <input type="submit" value="Update" class="btn">
        <a href="/"><button type="button" class="btn">Back</button></a>
    </form>
    <h3>{{ msg }}</h3>
</body>
</html>
