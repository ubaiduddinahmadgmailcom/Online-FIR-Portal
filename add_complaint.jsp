<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Police Complaint Portal | File Complaint</title>

    <style>
        :root {
            --nav-bg: #0b1b2b;
            --nav-bg-dark: #050d17;
            --primary: #0b4f7d;
            --primary-dark: #063353;
            --accent: #f39c12;
            --bg: #f3f4f6;
            --card-bg: #ffffff;
            --border: #e5e7eb;
            --text-main: #111827;
            --text-muted: #6b7280;
            --radius-lg: 14px;
            --radius-md: 10px;
            --shadow: 0 10px 30px rgba(15, 23, 42, 0.12);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
        }

        body {
            background: var(--bg);
            color: var(--text-main);
        }

        /* NAVIGATION BAR */
        .navbar {
            background: linear-gradient(90deg, var(--nav-bg-dark), var(--nav-bg));
            padding: 14px 40px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 12px rgba(15,23,42,0.4);
        }

        .navbar .logo-area {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .navbar img {
            height: 42px;
            filter: brightness(0) invert(1);
        }

        .navbar .title-block {
            display: flex;
            flex-direction: column;
        }

        .navbar .title {
            font-size: 18px;
            font-weight: 600;
            letter-spacing: 0.14em;
            text-transform: uppercase;
        }

        .navbar .subtitle {
            font-size: 12px;
            color: #e5e7eb;
        }

        /* MAIN CONTAINER */
        .container {
            width: 96%;
            max-width: 880px;
            margin: 28px auto;
        }

        .card {
            background: var(--card-bg);
            padding: 22px 22px 24px;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow);
            border: 1px solid var(--border);
        }

        .form-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 10px;
            margin-bottom: 16px;
        }

        .form-title-block h1 {
            font-size: 20px;
            font-weight: 600;
            color: var(--primary-dark);
            margin-bottom: 4px;
        }

        .form-title-block p {
            font-size: 13px;
            color: var(--text-muted);
        }

        .badge-light {
            padding: 4px 10px;
            border-radius: 999px;
            background: #eff6ff;
            border: 1px solid #bfdbfe;
            font-size: 11px;
            color: #1d4ed8;
            font-weight: 500;
        }

        /* FORM ELEMENTS */
        form {
            margin-top: 10px;
        }

        .form-group {
            margin-top: 14px;
        }

        .form-group label {
            display: block;
            font-weight: 500;
            font-size: 13px;
            color: #111827;
            margin-bottom: 5px;
        }

        .form-control,
        .form-select,
        .form-file,
        textarea {
            width: 100%;
            padding: 10px 11px;
            border-radius: var(--radius-md);
            border: 1px solid #d1d5db;
            font-size: 14px;
            outline: none;
            transition: border 0.2s ease, box-shadow 0.2s ease;
            background-color: #ffffff;
        }

        textarea {
            resize: vertical;
            min-height: 90px;
        }

        .form-control:focus,
        .form-select:focus,
        .form-file:focus,
        textarea:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 2px rgba(11,79,125,0.18);
        }

        .hint {
            font-size: 12px;
            color: var(--text-muted);
            margin-top: 2px;
        }

        /* BUTTONS */
        .btn-primary {
            width: 100%;
            padding: 11px 14px;
            margin-top: 20px;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            border: none;
            border-radius: var(--radius-md);
            color: white;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s ease;
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, var(--primary-dark), var(--primary));
            box-shadow: 0 8px 20px rgba(15, 23, 42, 0.35);
        }

        .btn-secondary {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #f9fafb;
            padding: 7px 12px;
            border-radius: 999px;
            color: var(--primary-dark);
            border: 1px solid #d1d5db;
            font-size: 13px;
            cursor: pointer;
            margin-top: 4px;
        }

        .btn-secondary:hover {
            background: #eef2ff;
        }

        .btn-secondary span {
            font-size: 15px;
        }

        /* TRANSLATION SECTION */
        .translation-box {
            background: #f9fafb;
            padding: 14px 14px 12px;
            border-radius: var(--radius-md);
            border: 1px solid #e5e7eb;
            margin-top: 14px;
        }

        .translation-header {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 6px;
        }

        .translation-header span.icon {
            width: 20px;
            height: 20px;
            border-radius: 999px;
            background: #e0f2fe;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
            color: #0369a1;
        }

        .translation-header span.text {
            font-size: 13px;
            font-weight: 500;
            color: #0f172a;
        }

        .translation-controls {
            display: flex;
            gap: 10px;
            margin-top: 6px;
            align-items: center;
            flex-wrap: wrap;
        }

        .translation-controls select {
            min-width: 160px;
        }

        .preview-box {
            border: 1px solid #e5e7eb;
            background: white;
            padding: 8px 10px;
            border-radius: 8px;
            min-height: 60px;
            margin-top: 8px;
            font-size: 13px;
            color: var(--text-main);
        }

        @media (max-width: 720px) {
            .navbar {
                padding: 12px 16px;
            }

            .container {
                margin: 18px auto;
            }

            .card {
                padding: 16px 14px 18px;
            }

            .form-header {
                flex-direction: column;
                gap: 6px;
            }
        }
    </style>

    <script>
        function captureLocation() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function (pos) {
                    document.getElementById('report_lat').value = pos.coords.latitude;
                    document.getElementById('report_lng').value = pos.coords.longitude;
                });
            }
        }
        window.onload = captureLocation;

        function recomputeWithLive() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function (pos) {
                    window.location.href = "add?lat=" + pos.coords.latitude + "&lng=" + pos.coords.longitude;
                });
            }
        }

        async function translateText() {
            const txt = document.getElementById("description").value.trim();
            const lang = document.getElementById("lang").value;

            if (!txt || !lang) {
                alert("Please enter description and select a language.");
                return;
            }

            try {
                const res = await fetch("https://libretranslate.de/translate", {
                    method: "POST",
                    headers: { "Content-Type": "application/json" },
                    body: JSON.stringify({ q: txt, source: "auto", target: lang })
                });

                const data = await res.json();
                if (data && data.translatedText) {
                    document.getElementById("translated_description").value = data.translatedText;
                    document.getElementById("preview").innerText = data.translatedText;
                } else {
                    alert("Translation service returned an unexpected response.");
                }
            } catch (e) {
                alert("Unable to translate at the moment. Please try again later.");
                console.error(e);
            }
        }
    </script>
</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo-area">
        <img src="https://cdn-icons-png.flaticon.com/512/1048/1048945.png" alt="Logo">
        <div class="title-block">
            <div class="title">POLICE COMPLAINT PORTAL</div>
            <div class="subtitle">Online FIR & Complaint Registration</div>
        </div>
    </div>
</div>

<!-- PAGE CONTENT -->
<div class="container">
    <div class="card">
        <div class="form-header">
            <div class="form-title-block">
                <h1>Register a Complaint</h1>
                <p>Fill in the details below to submit a complaint to your nearest police station.</p>
            </div>
            <div>
                <span class="badge-light">Secure • Encrypted Submission</span>
            </div>
        </div>

        <button type="button" class="btn-secondary" onclick="recomputeWithLive()">
            <span>📍</span> Use My Live Location
        </button>
        <p class="hint">We’ll use your approximate location to suggest the nearest police station.</p>

        <form action="AddComplaintServlet" method="post" enctype="multipart/form-data">
            <!-- Hidden location fields -->
            <input type="hidden" id="report_lat" name="report_lat">
            <input type="hidden" id="report_lng" name="report_lng">

            <div class="form-group">
                <label for="police_station_id">Select Police Station</label>
                <select id="police_station_id" name="police_station_id" class="form-select" required>
                    <option value="">-- Select Nearest Station --</option>
                    <%
                        java.util.List<String[]> stations = (java.util.List<String[]>) request.getAttribute("stations");
                        if (stations != null) {
                            for (String[] st : stations) {
                    %>
                        <option value="<%= st[0] %>"><%= st[1] %> - <%= st[4] %> km</option>
                    <%      }
                        }
                    %>
                </select>
                <div class="hint">Choose the station closest to the place of incident.</div>
            </div>

            <!-- Complaint Category: single searchable input with datalist -->
            <div class="form-group">
                <label for="category">Complaint Category</label>
                <input
                    type="text"
                    id="category"
                    name="category"
                    class="form-control"
                    list="categoryList"
                    placeholder="Start typing to search and select a category"
                    required
                >
                <datalist id="categoryList">
                    <option value="General Crime">
                    <option value="Theft">
                    <option value="Robbery">
                    <option value="Burglary">
                    <option value="Fraud">
                    <option value="Cyber Crime">
                    <option value="Online Fraud">
                    <option value="Harassment">
                    <option value="Domestic Violence">
                    <option value="Assault">
                    <option value="Sexual Offence">
                    <option value="Kidnapping">
                    <option value="Missing Person">
                    <option value="Threat / Blackmail">
                    <option value="Vandalism / Property Damage">
                    <option value="Traffic Violation">
                    <option value="Drug Related">
                    <option value="Illegal Weapons">
                    <option value="Lost Property">
                    <option value="Public Nuisance">
                    <option value="Other">
                </datalist>
                <div class="hint">Type a few letters (e.g., “cyb”, “theft”) and choose from the suggestions.</div>
            </div>

            <div class="form-group">
                <label for="face">Your Face (Photo)</label>
                <input type="file" id="face" name="face" class="form-file" required>
                <div class="hint">Upload a clear recent photo for identity verification.</div>
            </div>

            <div class="form-group">
                <label for="crimeImages">Crime Images (Optional)</label>
                <input type="file" id="crimeImages" name="crimeImages" class="form-file" multiple>
                <div class="hint">Attach any photos related to the incident, if available.</div>
            </div>

            <div class="form-group">
                <label for="description">Incident Description</label>
                <textarea id="description" name="description" class="form-control" required
                          placeholder="Describe the incident, including date, time, people involved, and any other important details."></textarea>
            </div>

            <!-- TRANSLATION -->
            <div class="translation-box">
                <div class="translation-header">
                    <span class="icon">🌐</span>
                    <span class="text">Translate Description (optional)</span>
                </div>
                <p class="hint">
                    If you prefer, translate your description to another language for easier understanding.
                </p>

                <div class="translation-controls">
                    <select id="lang" class="form-select">
                        <option value="">Select language</option>
                        <option value="en">English</option>
                        <option value="hi">Hindi</option>
                        <option value="mr">Marathi</option>
                    </select>
                    <button type="button" class="btn-secondary" onclick="translateText()">
                        <span>↻</span> Translate
                    </button>
                </div>

                <div class="preview-box" id="preview"></div>
            </div>

            <input type="hidden" id="translated_description" name="translated_description">

            <button type="submit" class="btn-primary">Submit Complaint</button>
        </form>
    </div>
</div>

</body>
</html>