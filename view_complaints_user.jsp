<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    java.util.List<String[]> rows = (java.util.List<String[]>) request.getAttribute("rows");
    boolean hasRows = (rows != null && !rows.isEmpty());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Complaints | Online FIR Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
          rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --bg1: #050b16;
            --bg2: #0b1b2b;
            --primary: #0b4f7d;
            --primary-soft: #e0f2ff;
            --accent: #f59e0b;
            --danger: #e11d48;
            --text-main: #111827;
            --text-muted: #6b7280;
            --border: #e5e7eb;
            --radius-lg: 14px;
            --radius-md: 8px;
            --shadow: 0 14px 40px rgba(15, 23, 42, 0.45);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
        }

        body {
            background:
                radial-gradient(circle at top left, rgba(15, 76, 129, 0.55), transparent 55%),
                linear-gradient(135deg, var(--bg1), var(--bg2));
            min-height: 100vh;
            display: flex;
            align-items: flex-start;
            justify-content: center;
            padding: 32px 14px;
            color: var(--text-main);
        }

        .shell {
            width: 100%;
            max-width: 1120px;
            background: #ffffff;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow);
            padding: 22px 22px 24px;
            position: relative;
        }

        /* Header */
        .shell-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 16px;
            gap: 14px;
        }

        .title-block {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .title-icon {
            width: 40px;
            height: 40px;
            border-radius: 999px;
            background: radial-gradient(circle at 30% 0%, #93c5fd, #1d4ed8);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #e5edff;
            font-size: 20px;
        }

        .title-text h1 {
            font-size: 20px;
            font-weight: 600;
            color: var(--text-main);
        }

        .title-text p {
            font-size: 13px;
            color: var(--text-muted);
            margin-top: 2px;
        }

        .badge {
            padding: 4px 10px;
            border-radius: 999px;
            background: #eff6ff;
            border: 1px solid #bfdbfe;
            font-size: 11px;
            color: #1d4ed8;
            font-weight: 500;
        }

        /* Table wrapper */
        .table-wrapper {
            margin-top: 10px;
            border-radius: var(--radius-md);
            border: 1px solid var(--border);
            overflow: hidden;
            background: #ffffff;
        }

        .table-scroll {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 680px;
        }

        thead th {
            background: #1e3a8a;
            color: #fff;
            text-align: left;
            padding: 11px 16px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.04em;
            text-transform: uppercase;
        }

        tbody td {
            padding: 11px 16px;
            font-size: 13px;
            border-top: 1px solid #e5e7eb;
            background: #ffffff;
        }

        tbody tr:nth-child(even) td {
            background: #f9fafb;
        }

        tbody tr:hover td {
            background: #eef2ff;
        }

        .text-muted {
            color: var(--text-muted);
        }

        .pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 3px 9px;
            border-radius: 999px;
            font-size: 12px;
            background: #eff6ff;
            color: #1d4ed8;
        }

        .pill i {
            font-size: 12px;
        }

        .station-pill {
            background: #ecfdf5;
            color: #047857;
        }

        .station-pill i {
            color: #047857;
        }

        .view-link {
            color: #2563eb;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            font-size: 13px;
        }

        .view-link i {
            margin-left: 6px;
            font-size: 13px;
        }

        .view-link:hover {
            color: #1d4ed8;
            text-decoration: underline;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 40px 16px;
        }

        .empty-state-icon {
            width: 50px;
            height: 50px;
            border-radius: 999px;
            background: #eff6ff;
            color: #1d4ed8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin: 0 auto 10px;
        }

        .empty-state h3 {
            font-size: 16px;
            margin-bottom: 4px;
            color: var(--text-main);
        }

        .empty-state p {
            font-size: 13px;
            color: var(--text-muted);
        }

        /* Footer actions */
        .shell-footer {
            margin-top: 18px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        .info-text {
            font-size: 12px;
            color: var(--text-muted);
        }

        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 9px 18px;
            background: #f3f4f6;
            color: var(--danger);
            border-radius: 999px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            border: 1px solid #fecaca;
            transition: background 0.25s ease, transform 0.25s ease, box-shadow 0.25s ease;
        }

        .btn-back i {
            font-size: 13px;
        }

        .btn-back:hover {
            background: #fee2e2;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(248, 113, 113, 0.35);
        }

        @media (max-width: 768px) {
            body {
                padding: 18px 10px;
            }

            .shell {
                padding: 18px 14px 20px;
            }

            .shell-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 8px;
            }

            .table-wrapper {
                border-radius: var(--radius-md);
            }

            table {
                min-width: 0;
            }
        }
    </style>
</head>
<body>
<div class="shell">
    <!-- Header -->
    <div class="shell-header">
        <div class="title-block">
            <div class="title-icon">
                <i class="fa-solid fa-file-shield"></i>
            </div>
            <div class="title-text">
                <h1>My Complaints</h1>
                <p>List of complaints you have submitted through the Online FIR Portal.</p>
            </div>
        </div>
        <div>
            <span class="badge">
                <i class="fa-solid fa-circle-info"></i>
                &nbsp;Showing your registered complaints
            </span>
        </div>
    </div>

    <!-- Table / Empty state -->
    <div class="table-wrapper">
        <% if (hasRows) { %>
        <div class="table-scroll">
            <table>
                <thead>
                <tr>
                    <th>User ID</th>
                    <th>Category</th>
                    <th>Police Station</th>
                    <th style="width: 120px;">Action</th>
                </tr>
                </thead>
                <tbody>
                <% for (String[] r : rows) { %>
                    <tr>
                        <td><span class="text-muted"><%= r[0] %></span></td>
                        <td>
                            <span class="pill">
                                <i class="fa-solid fa-tag"></i>
                                <%= r[1] %>
                            </span>
                        </td>
                        <td>
                            <span class="pill station-pill">
                                <i class="fa-solid fa-building-shield"></i>
                                <%= r[2] %>
                            </span>
                        </td>
                        <td>
                            <a class="view-link" href="view?complaintId=<%= r[3] %>">
                                View
                                <i class="fas fa-eye"></i>
                            </a>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        <% } else { %>
        <div class="empty-state">
            <div class="empty-state-icon">
                <i class="fa-regular fa-circle-xmark"></i>
            </div>
            <h3>No complaints found</h3>
            <p>
                You have not registered any complaints yet. Use the File a Complaint option from your dashboard
                to submit a new complaint.
            </p>
        </div>
        <% } %>
    </div>

        <!-- Footer actions -->
    <div class="shell-footer">
        <div class="info-text">
            Tip: Keep your FIR / complaint number noted for faster follow‑up with the police station.
        </div>
       
    </div>
</div>
</body>
</html>