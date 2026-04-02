<!DOCTYPE html>
<html>
<head>
    <title>View Students</title>
    <style>
        body {
            background-color: beige;
            font-family: Arial;
            text-align: center;
            padding-top: 40px;
        }
        h2 {
            font-size: 30px;
        }
        table {
            margin: 0 auto;
            border-collapse: collapse;
            width: 80%;
        }
        th, td {
            padding: 12px;
            border: 1px solid black;
        }
        th {
            background-color: #222;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #eee;
        }
        .btn {
            margin-top: 20px;
            background-color: #4CAF50;
            color: white;
            padding: 10px 25px;
            font-size: 16px;
            border-radius: 8px;
            border: none;
        }
        .btn:hover {
            background-color: #388e3c;
        }
    </style>
</head>
<body>
    <h2>All Student Records</h2>
    <table>
        <tr>
            <th>Roll No</th>
            <th>Name</th>
            <th>Sub1</th>
            <th>Sub2</th>
            <th>Sub3</th>
        </tr>
        % for row in rows:
        <tr>
            % for col in row:
                <td>{{ col }}</td>
            % end
        </tr>
        % end
    </table>
    <br>
    <a href="/"><button class="btn">Back</button></a>
</body>
</html>
