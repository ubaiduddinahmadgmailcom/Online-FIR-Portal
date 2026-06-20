<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <title>Register - Online FIR</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <!-- Google Font (optional) -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

        <!-- Font Awesome (icons, optional) -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

        <!-- Select2 (searchable dropdown) -->
        <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />

        <style>
            :root {
                --primary: #2563eb;
                --primary-dark: #1d4ed8;
                --bg: #f3f4f6;
                --card-bg: #ffffff;
                --border: #e5e7eb;
                --text-main: #111827;
                --text-muted: #6b7280;
                --danger: #dc2626;
                --success: #16a34a;
            }

            * {
                box-sizing: border-box;
            }

            body {
                margin: 0;
                font-family: 'Poppins', sans-serif;
                background: var(--bg);
                color: var(--text-main);
            }

            /* SIMPLE TOP BAR */
            .header {
                background: #0f172a;
                color: #f9fafb;
                padding: 12px 24px;
                display: flex;
                align-items: center;
                justify-content: space-between;
                box-shadow: 0 2px 8px rgba(15,23,42,0.4);
            }

            .header-left {
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .header-left img {
                height: 32px;
            }

            .header-title {
                margin: 0;
                font-size: 18px;
                font-weight: 600;
                letter-spacing: 0.06em;
                text-transform: uppercase;
            }

            .header-subtitle {
                font-size: 12px;
                color: #cbd5f5;
            }

            /* MAIN CONTAINER */
            .page-wrapper {
                min-height: calc(100vh - 56px);
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 24px 12px;
            }

            .card {
                width: 100%;
                max-width: 520px;
                background: var(--card-bg);
                border-radius: 12px;
                border: 1px solid var(--border);
                box-shadow: 0 10px 30px rgba(15, 23, 42, 0.10);
                padding: 22px 22px 24px;
            }

            .card-header {
                margin-bottom: 10px;
            }

            .card-header h2 {
                margin: 0;
                font-size: 22px;
                font-weight: 600;
            }

            .card-header p {
                margin: 4px 0 0;
                font-size: 13px;
                color: var(--text-muted);
            }

            .card-header a {
                color: var(--primary);
                text-decoration: none;
                font-weight: 500;
            }

            .card-header a:hover {
                text-decoration: underline;
            }

            .section-title {
                margin-top: 18px;
                margin-bottom: 4px;
                font-size: 11px;
                letter-spacing: 0.12em;
                text-transform: uppercase;
                color: #9ca3af;
            }

            form {
                margin-top: 4px;
            }

            .form-group {
                margin-top: 12px;
            }

            .form-label {
                display: block;
                font-size: 13px;
                font-weight: 500;
                margin-bottom: 4px;
            }

            .label-caption {
                font-size: 11px;
                color: #9ca3af;
                margin-left: 4px;
                font-weight: 400;
            }

            .row {
                display: flex;
                flex-wrap: wrap;
                gap: 12px 14px;
            }

            .col-half {
                flex: 1 1 calc(50% - 7px);
            }

            .col-full {
                flex: 1 1 100%;
            }

            .form-control {
                width: 100%;
                padding: 9px 10px;
                font-size: 13px;
                border-radius: 8px;
                border: 1px solid var(--border);
                background-color: #ffffff;
                outline: none;
                transition: border-color 0.16s ease, box-shadow 0.16s ease;
            }

            .form-control:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 2px rgba(37,99,235,0.16);
            }

            .form-control::placeholder {
                color: #9ca3af;
            }

            /* Select2 overrides to match inputs */
            .select2-container--default .select2-selection--single {
                height: 36px;
                border-radius: 8px;
                border: 1px solid var(--border);
                display: flex;
                align-items: center;
                padding: 0 6px;
                font-size: 13px;
            }

            .select2-container--default .select2-selection--single .select2-selection__rendered {
                line-height: 36px;
                color: var(--text-main);
            }

            .select2-container--default .select2-selection--single .select2-selection__arrow {
                height: 100%;
                right: 6px;
            }

            .select2-container--open .select2-selection--single {
                border-color: var(--primary);
                box-shadow: 0 0 0 2px rgba(37,99,235,0.16);
            }

            .select2-dropdown {
                border-radius: 8px;
                border-color: #d1d5db;
                box-shadow: 0 12px 30px rgba(15,23,42,0.18);
            }

            .error-text {
                font-size: 11px;
                margin-top: 3px;
                color: var(--danger);
            }

            .success-text {
                font-size: 11px;
                margin-top: 3px;
                color: var(--success);
            }

            .btn-primary {
                width: 100%;
                margin-top: 16px;
                padding: 10px 12px;
                border-radius: 999px;
                border: none;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                background: linear-gradient(135deg, var(--primary), var(--primary-dark));
                color: #ffffff;
                box-shadow: 0 10px 25px rgba(37,99,235,0.5);
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
            }

            .btn-primary:hover {
                box-shadow: 0 14px 30px rgba(37,99,235,0.6);
            }

            .btn-primary i {
                font-size: 13px;
            }

            .form-note {
                margin-top: 8px;
                font-size: 11px;
                color: var(--text-muted);
                text-align: center;
            }

            @media (max-width: 600px) {
                .header {
                    padding: 10px 14px;
                }

                .header-title {
                    font-size: 16px;
                }

                .page-wrapper {
                    padding: 18px 10px;
                }

                .card {
                    padding: 18px 16px 20px;
                }

                .col-half {
                    flex-basis: 100%;
                }
            }
        </style>

        <!-- jQuery + Select2 JS -->
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

        <script>
            function sendOTP() {
                var email = document.getElementById("email").value;

                if (email === "") {
                    alert("Please enter email first");
                    return;
                }

                fetch("SendOTPServlet", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: "email=" + encodeURIComponent(email)
                })
                        .then(response => response.text())
                        .then(data => {
                            document.getElementById("otpSection").style.display = "block";
                            document.getElementById("otpMessage").innerHTML =
                                    "<span style='color:green;'>OTP sent to your email</span>";
                        });
            }

            function verifyOTP() {
                var otp = document.getElementById("otpInput").value;

                fetch("VerifyOTPServlet", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: "otp=" + encodeURIComponent(otp)
                })
                        .then(response => response.text())
                        .then(data => {
                            if (data.trim() === "success") {
                                document.getElementById("otpMessage").innerHTML =
                                        "<span style='color:green;'>Email Verified ✓</span>";
                            } else {
                                document.getElementById("otpMessage").innerHTML =
                                        "<span style='color:red;'>Invalid OTP</span>";
                            }
                        });
            }

            /* MOBILE VALIDATION */
            function validateMobile() {
                var mobileInput = document.getElementById("contact");
                var mobile = mobileInput.value;
                var error = document.getElementById("mobileError");

                // Only digits
                mobile = mobile.replace(/[^0-9]/g, '');
                mobileInput.value = mobile;

                if (mobile.length === 0) {
                    error.textContent = "";
                    return;
                }

                if (!/^[6-9]/.test(mobile)) {
                    error.textContent = "Enter valid mobile number";
                    error.className = "error-text";
                } else if (mobile.length < 10) {
                    error.textContent = "Mobile number must be 10 digits";
                    error.className = "error-text";
                } else {
                    error.textContent = "";
                }
            }

            /* PASSWORD VALIDATION */
            function validatePassword() {
                var password = document.getElementById("password").value;
                var error = document.getElementById("passError");

                if (password.length === 0) {
                    error.textContent = "";
                    error.className = "error-text";
                    return;
                }

                if (password.length < 8) {
                    error.textContent = "Password must be at least 8 characters";
                    error.className = "error-text";
                } else if (!/[A-Z]/.test(password)) {
                    error.textContent = "Must contain at least 1 uppercase letter";
                    error.className = "error-text";
                } else if (!/[a-z]/.test(password)) {
                    error.textContent = "Must contain at least 1 lowercase letter";
                    error.className = "error-text";
                } else if (!/[0-9]/.test(password)) {
                    error.textContent = "Must contain at least 1 number";
                    error.className = "error-text";
                } else if (!/[@$!%*?&]/.test(password)) {
                    error.textContent = "Must contain at least 1 special character (@$!%*?&)";
                    error.className = "error-text";
                } else {
                    error.textContent = "Strong password";
                    error.className = "success-text";
                }

                validateConfirmPassword();
            }

            /* CONFIRM PASSWORD VALIDATION */
            function validateConfirmPassword() {
                var password = document.getElementById("password").value;
                var cpassword = document.getElementById("cpassword").value;
                var error = document.getElementById("cpassError");

                if (cpassword.length === 0) {
                    error.textContent = "";
                    error.className = "error-text";
                    return;
                }

                if (password !== cpassword) {
                    error.textContent = "Passwords do not match";
                    error.className = "error-text";
                } else {
                    error.textContent = "Passwords match";
                    error.className = "success-text";
                }
            }

            /* INDIA STATE → CITY DATA */
            var indiaData = {
                "Andhra Pradesh": ["Adoni", "Addanki", "Ainavolu", "Alampur", "Alipur", "Allagadda", "Alur", "Amadalavalasa", "Amalapuram", "Amaravati", "Anakapalle", "Anantapur", "Annavaram", "Araku Valley", "Atmakur", "Atmakuru", "Avanigadda", "Ayirāla", "Badvel", "Bagepalli", "Ballari", "Banganapalli", "Bangarapet", "Bapatla", "Benz Circle", "Bhadrāchalam", "Bheemili", "Bheemunipatnam", "Bhimavaram", "Bhimulavaripalem", "Bhogopuram", "Bobbili", "Brahmapur", "Buckinghampet", "Challakere", "Chandragiri", "Chintalapudi", "Chintamani", "Chintapalle", "Chipurupalle", "Chirala", "Chittoor", "Chodavaram", "Darsi", "Dharmavaram", "Dhone", "Dindi", "Draksharama", "Dumbriguda", "Dwaraka Tirumala", "Eluru", "Gajapatinagaram", "Gandikota", "Gannavaram", "Gauribidanur", "Giddalur", "Gooty", "Gudibanda", "Gudivada", "Gudiyatham", "Gudur", "Gummidipundi", "Guntakal", "Guntur", "Gunupur", "Guruzala", "Hindupur", "Hiriyur", "Horsley Hills", "Ichchapuram", "Irukkam Island", "Jaggayyapeta", "Jammalamadugu", "Jangareddigudem", "Kadapa", "Kadiri", "Kaikalur", "Kakinada", "Kalyandurg", "Kamalapuram", "Kanakammachattram", "Kandukur", "Kanigiri", "Kanipakam", "Katpadi", "Kavali", "Kavutaram", "Koilkuntla", "Kolhapur", "Kondapalle", "Konta", "Kottapeta", "Kovvur", "Krishnagiri", "Krīshnāpatnam", "Kuppam", "Kurnool", "Lambasingi", "Lepakshi", "Machilipatnam", "Madakasira", "Madanapalle", "Madhira", "Madhugiri", "Madkar", "Malakanagiri", "Mandapeta", "Mangalagiri", "Mantralayam", "Manvi", "Mardagūda", "Maredumilli", "Markapur", "Molakalmuru", "Mopidevi", "Mulapadava", "Mulbagal", "Mummidivaram", "Muttukadu", "Nandigama"],
                "Arunachal Pradesh": ["Aalo", "Along", "Anini", "Anjaw", "Balek", "Balemu", "Balijan", "Bameng", "Bana", "Banderdewa", "Basar", "Bene", "Bhalukpong", "Bichom", "Bilat", "Boleng", "Bomdila", "Bordumsa", "Borguli", "Bubang", "Chakma", "Chambang", "Changlang", "Chopelling", "Chowkham", "Chyangtajo", "Dadam", "Dahung", "Dali", "Dambuk", "Damin", "Daporijo", "Darka", "Deban", "Deed", "Deomali", "Desali", "Dirang", "Doimukh", "Dumporijo", "Etalin", "Gandhigram", "Geku", "Gelling", "Giba", "Gispu", "Godak", "Hawai", "Hiya", "Hukanjuri", "Hunli", "Iduli", "Innao", "Itanagar", "Jairampur", "Jang", "Jia", "K/nokno", "Kaimai", "Kalaktang", "Kamlang Nagar", "Kanubari", "Kapu", "Karko", "Kaying", "Kebang", "Khelong", "Khonsa", "Kharsang", "Khemiyong", "Kherem Bisa", "Kitpi", "Koloriang", "Kombo", "Koranu", "Korang", "Kronli", "Kutum", "Lada", "Lallung", "Lathao", "Lazu", "Lemiking", "Likabali", "Liromoba", "Lohitpur", "Longding", "Lumla", "Mahadevpur", "Manmao", "Mariyang", "Mebo", "Mechuka", "Medo", "Miao", "Migging", "Mikong", "Mirem", "Momong", "Monigong", "Mukto", "Naharlagun", "Nafra", "Namchik", "Namsai", "Nampong", "Nari", "Niausa", "Nirjuli", "Nyapin", "Old Ziro", "Oyan", "Paglam", "Pangin", "Pasighat", "Payum", "Pipu-dipu", "Roing", "Rumgong", "Rupa", "Sagalee", "Sangram", "Sangti", "Sarli", "Seijosa", "Seppa", "Shergaon", "Shimong", "Singa", "Singchung", "Siyum", "Tali", "Taliha", "Tato", "Tawang", "Tezu", "Thingbu", "Thinsa", "Thrizino", "Tirbin", "Tuting", "Vijaynagar", "Wakka", "Yachuli", "Yangkang", "Yingkiong", "Yomcha", "Yupia", "Zemithang", "Ziro"],
                "Assam": ["Abhayapuri", "Agomani", "Amguri", "Anand Nagar", "Badarpur", "Bahbari Gaon", "Bamun Sualkuchi", "Barpeta", "Barpeta Road", "Basugaon", "Bihpuria", "Bijni", "Bilasipara", "Bohari", "Bokajan", "Bokakhat", "Bongaigaon", "Borgolai Grant No.11", "Borpathar", "Chabua", "Chandrapur Baghicha", "Chapar", "Chapakhowa", "Dergaon", "Dharapur", "Dhemaji", "Dhekiajuli", "Dhing", "Dhubri", "Dibrugarh", "Digboi", "Dimaruguri", "Diphu", "Doboka", "Dokmoka", "Donkamokam", "Doom Dooma", "Duliajan", "Duni", "Gauripur", "Goalpara", "Gohpur", "Golaghat", "Golokganj", "Goreswar", "Gossaigaon", "Guwahati", "Haflong", "Hailakandi", "Hamren", "Hojai", "Howli", "Howraghat", "Jagiroad", "Jamugurihat", "Jonai Bazar", "Jorhat", "Kampur", "Karimganj", "Kharupetia", "Kharijapikon", "Kochpara", "Kokrajhar", "Lakhimpur", "Lakhipur", "Lala", "Lanka", "Lido Tikok", "Lido Town", "Lumding", "Mahur", "Maibang", "Majgaon", "Makum", "Mangaldoi", "Mankachar", "Margherita", "Mariani", "Moran Town", "Morigaon", "Nagaon", "Naharkatia", "Namrup", "Nazira", "New Bongaigaon", "North Guwahati", "North Lakhimpur", "Pathsala", "Palashbari", "Rangapara", "Rangia", "Roha", "Sarthebari", "Sarupathar", "Sorbhog", "Silapathar", "Silchar", "Sivasagar", "Simaluguri", "Sonari", "Sualkuchi", "Tangla", "Teok", "Tezpur", "Tihu", "Tinsukia", "Titabor", "Umrangso"],
                "Bihar": ["Patna", "Gaya", "Bhagalpur", "Muzaffarpur", "Bihar Sharif", "Purnia", "Darbhanga", "Arrah", "Begusarai", "Katihar", "Munger", "Chapra", "Bettiah", "Saharsa", "Sasaram", "Siwan", "Hajipur", "Motihari", "Araria", "Bagaha", "Jamui", "Jehanabad", "Aurangabad", "Sitamarhi", "Dehri", "Bhabua", "Khagaria", "Kishanganj", "Lakhisarai", "Madhepura", "Madhubani", "Samastipur", "Sheohar", "Sheikhpura", "Supaul", "Arwal", "Banka", "Buxar", "Barh", "Bihata", "Barahiya", "Bairgania", "Bakhri", "Balia", "Bangaon", "Banmankhi Bazar", "Barbigha", "Behea", "Belsand", "Benipur", "Bodh Gaya", "Chakia", "Chanpatia", "Dalsinghsarai", "Danapur", "Daudnagar", "Dhaka", "Dighwara", "Dumraon", "Forbesganj", "Gogri Jamalpur", "Gopalganj", "Hilsa", "Hisua", "Islampur", "Jagdishpur", "Jamalpur", "Jhajha", "Jhanjharpur", "Jogabani", "Kanti", "Kasba", "Khagaul", "Lalganj", "Mahnar Bazar", "Makhdumpur", "Manihari", "Marhaura", "Masaurhi", "Mirganj", "Mokama", "Narkatiaganj", "Naugachhia", "Nawada", "Nokha", "Piro", "Pupri", "Rafiganj", "Rajgir", "Ramnagar", "Raxaul", "Revelganj", "Rosera", "Sultanganj", "Supaul", "Warisaliganj"],
                "Chhattisgarh": ["Raipur", "Bhilai", "Bilaspur", "Korba", "Rajnandgaon", "Raigarh", "Jagdalpur", "Ambikapur", "Dhamtari", "Chirmiri", "Dalli-Rajhara", "Mahasamund", "Naya Raipur", "Kanker", "Kawardha", "Dongargarh", "Gobranawapara", "Jashpurnagar", "Balod", "Bemetara", "Bhatapara", "Baikunthpur", "Sakti", "Kondagaon", "Manendragarh", "Mungeli", "Saraipali", "Katghora", "Akaltara", "Bade Bacheli", "Kirandul", "Dipka", "Surajpur", "Tilda-Newra", "Arang", "Bagbahara", "Basna", "Pathalgaon", "Narayanpur", "Sukma", "Bishrampur", "Champa", "Gandai", "Gaurella", "Pendra", "Kharod", "Kharsia", "Sarangarh", "Shivrinarayan", "Simga", "Takhatpur", "Dharamjaigarh", "Gharghoda", "Bhanupratappur", "Antagarh", "Kunkuri", "Dantewada", "Bijapur", "Kurud", "Dhamdha", "Ramanujganj", "Bodri", "Khairagarh", "Chhuikhadan", "Bhilai Charoda", "Jamul", "Kumhari", "Sirgiti", "Lingiyadih", "Birgaon", "Akoli", "Ambagarh Chowki" ],
                "Delhi": ["Municipal Corporation of Delhi", "New Delhi Municipal Council", "Delhi Cantonment Board", "Aali", "Ali Pur", "Asola", "Aya Nagar", "Babarpur", "Bakhtawarpur", "Bakkar Wala", "Bankauli", "Bankner", "Bapraula", "Baqiabad", "Barwala", "Bawana", "Begum Pur", "Bhalswa Jahangirpur", "Bhati", "Bhor Garh", "Burari", "Chandan Hola", "Chattarpur", "Chhawala", "Chilla Saroda Bangar", "Chilla Saroda Khadar", "Daryapur Kalan", "Dayalpur", "Dallopura", "Dindarpur", "Deoli", "Dera Mandi", "Fatehpur Beri", "Gharonda Neemka Bangar", "Gharoli", "Gheora", "Gokalpur", "Ghitorni", "Hastsal", "Holambi kalan", "Holambi khurd", "Ibrahimpur", "Jaitpur", "Jiwanpur", "Jaffrabad", "Jharoda Kalan", "Jonapur", "Jharoda Majra Burari", "Kanjhawala", "Kamalpur Majra Burari", "Kapas Hera", "Karala", "Karawal Nagar", "Kair", "Khanpur Dhani", "Khajoori Khas", "Khera", "Khera Kalan", "Khera Khurd", "Kirari Suleman Nagar", "Kondli", "Kotla Mahigiran", "Kusumpur", "Ladpur", "Libaspur", "Maidan Garhi", "Mehrauli", "Mukhmelpur", "Moradabad Pahari", "Malikpur Kohi alias Rangpuri", "Mithepur", "Molarband", "Mirpur Turk", "Mubarak Pur Dabas", "Mustafabad", "Mohammad Pur Majri", "Mandoli", "Mukandpur", "Mundka", "Mitraon", "Nilothi", "Nangloi Jat", "Nithari", "Neb Sarai", "Nangli Sakrawati", "Pooth Kalan", "Pooth Khurd", "Pul Pehlad", "Prahlad Pur Bangar", "Qadipur", "Quammruddin Nagar", "Rajapur Khurd", "Rajokri", "Rani Khera", "Roshanpura", "Sultanpur Majra", "Saidabad", "Shakarpur Baramad", "Sadatpur Gujran", "Siraspur", "Sahibabad Daulatpur", "Shafipur Ranhola", "Tikri Kalan", "Sambhalka" ],
                "Goa": ["Panaji", "Margao", "Vasco da Gama", "Mapusa", "Ponda", "Mormugao", "Bicholim", "Valpoi", "Pernem", "Canacona", "Cuncolim", "Quepem", "Sanguem", "Calangute", "Candolim", "Anjuna", "Arambol", "Bambolim", "Aldona", "Curtorim", "Davorlim", "Navelim", "Raia", "Sancoale", "Verna", "Colva", "Benaulim", "Cortalim", "Chicalim", "Siolim", "Assagao", "Parra", "Reis Magos", "Nerul", "Betim", "Chimbel", "Merces", "Taleigao", "St. Cruz", "Azossim", "Mandur", "Agacaim", "Assolna", "Velim", "Ambelim", "Xeldem", "Curchorem" ],
                "Gujarat": ["Ahmedabad", "Surat", "Vadodara", "Rajkot", "Bhavnagar", "Jamnagar", "Junagadh", "Gandhinagar", "Anand", "Navsari", "Morbi", "Nadiad", "Surendranagar", "Bharuch", "Mehsana", "Bhuj", "Porbandar", "Palanpur", "Valsad", "Vapi", "Gondal", "Veraval", "Godhra", "Patan", "Kalol", "Dahod", "Botad", "Amreli", "Deesa", "Jetpur-Navagadh", "Dhoraji", "Mahuva", "Savarkundla", "Visnagar", "Dhrangadhra", "Anjar", "Wadhwan", "Keshod", "Dholka", "Kadi", "Sidhpur", "Bilimora", "Borsad", "Himmatnagar", "Unjha", "Viramgam", "Bardoli", "Palitana", "Una", "Petlad", "Sihor", "Halol", "Kapadvanj", "Mandvi", "Wankaner", "Limbdi", "Jasdan", "Jambusar", "Chhaya", "Dehgam", "Thangadh", "Khambhalia", "Vyara", "Rajpipla", "Balasinor", "Dwarka", "Lunawada", "Idar", "Kodinar", "Sanand", "Rajula", "Radhanpur", "Umreth", "Bagasara", "Vijapur", "Bavla", "Mehmedabad", "Gariadhar", "Ranavav", "Dhandhuka", "Vallabh Vidyanagar", "Karamsad", "Mansa", "Manavadar", "Salaya", "Gadhada", "Karjan", "Talaja", "Khedbrahma", "Bhachau", "Pardi", "Dakor", "Jhalod", "Jafarabad", "Vadnagar", "Kalavad", "Halvad", "Kheda", "Dhrol", "Chhota Udepur", "Rapar", "Tharad", "Jamjodhpur", "Songadh", "Prantij", "Dhanera", "Umbergaon", "Chorvad", "Adalaj", "Alang", "Ambaji", "Ambaliyasan", "Amod", "Anandpar", "Andada", "Anklav", "Antaliya", "Arambhada", "Atul", "Baben", "Babra", "Bajwa", "Balitha", "Bantwa", "Bareja", "Barwala", "Bayad", "Becharaji", "Bhabhar", "Bhadkodara", "Bhagdawada", "Bhayavadar", "Chaklasi", "Chalthan", "Chorvad", "Chotila", "Dabhoi", "Devgadh Bariya", "Galteshwar", "Jambughoda", "Kathlal", "Mahudha", "Mandal", "Matar", "Netrang", "Sojitra", "Tarapur", "Vagra", "Valia", "Vaso" ],
                "Haryana": ["Adampur", "Ambala", "Ambala Cantt.", "Badli", "Badshahpur", "Bahadurgarh", "Bhiwani", "Charkhi Dadri", "Dharuhera", "Faridabad", "Ganaur", "Gurugram", "Hansi", "Hisar", "Jhajjar", "Jind", "Kaithal", "Karnal", "Mahendragarh", "Manesar", "Narnaul", "Palwal", "Panchkula", "Panipat", "Rewari", "Rohtak", "Sirsa", "Sonipat", "Yamunanagar"],
                "Himachal Pradesh": ["Shimla", "Dharamshala", "Solan", "Mandi", "Palampur", "Baddi", "Nahan", "Paonta Sahib", "Sundarnagar", "Chamba", "Una", "Kullu", "Hamirpur", "Bilaspur", "Manali", "Nalagarh", "Nurpur", "Kangra", "Parwanoo", "Dalhousie", "Rohru", "Rampur", "Santokhgarh", "Mehatpur Basdehra", "Nagrota Bagwan", "Jawalamukhi", "Jogindarnagar", "Dera Gopipur", "Sarkaghat", "Bhuntar", "Nadaun", "Theog", "Kasauli", "Gagret", "Chuari Khas", "Daulatpur", "Rajgarh", "Arki", "Seoni", "Talai", "Chaupal", "Rewalsar", "Jubbal", "Bhota", "Banjar", "Bharmour", "Naina Devi", "Narkanda", "Karsog", "Kotkhai", "Kalpa", "Reckong Peo", "Keylong", "Kaza", "Amb", "Baijnath", "Bakloh", "Chail", "Chintpurni", "Dagshai", "Gushaini", "Jibhi", "Kasol", "Khajjiar", "Kufri", "Mashobra", "McLeod Ganj", "Naggar", "Rampur Bushahr", "Sangla", "Sarahan", "Shoghi", "Tattapani", "Tosh", "Bir", "Billing", "Jutogh", "Sabathu", "Barog", "Barot", "Barsar", "Haripurdhar", "Hatkoti", "Indora", "Junga", "Kala Amb", "Kandaghat", "Kotgarh", "Naldehra", "Pooh", "Pragpur", "Sainj", "Shahpur", "Tira Sujanpur", "Tissa" ],
                "Jharkhand": ["Adityapur Municipal Corporation", "Basukinath Nagar Panchayat", "Bishrampur Nagar Parishad", "Bundu Nagar Panchayat", "Chaibasa Nagar Parishad", "Chakradharpur Nagar Parishad", "Chas Municipal Corporation", "Chatra Nagar Parishad", "Chirkunda Nagar Parishad", "Deoghar Municipal Corporation", "Dumka Nagar Parishad", "Garhwa Nagar Parishad", "Giridih Nagar Nigam", "Godda Nagar Parishad", "Gumla Nagar Parishad", "Hazaribagh Nagar Nigam", "Hussainabad Nagar Panchayat", "Jamtara Nagar Panchayat", "Jhumritilaiya Nagar Parishad", "Jugsalai Nagar Parishad", "Khunti Nagar Panchayat", "Koderma Nagar Panchayat", "Latehar Nagar Panchayat", "Lohardaga Nagar Parishad", "Madhupur Nagar Parishad", "Mango Nagar Nigam", "Manjhiaon Nagar Panchayat", "Medininagar Nagar Nigam", "Mihijham Nagar Parishad", "Pakur Nagar Parishad", "Phusro Nagar Parishad", "Rajmahal Nagar Panchayat", "Ramgarh Nagar Parishad", "Sahibganj Nagar Parishad", "Saraikela Nagar Panchayat", "Simdega Nagar Parishad", "Nagar Uttari Nagar Panchayat", "Chakulia Nagar Panchayat", "Jamshedpur (NAC)", "Kapali Nagar Parishad", "Domchanch Nagar Panchayat", "Barharwa Nagar Panchayat", "Chhattarpur Nagar Panchayat", "Dhanwar Nagar Panchayat", "Hariharganj Nagar Panchayat", "Barki Sarai Nagar Panchayat", "Mahagama Nagar Panchayat", "Dhanbad Municipal Corporation", "Ranchi Municipal Corporation"],
                "Karnataka": ["Bengaluru", "Mysuru", "Hubballi-Dharwad", "Mangaluru", "Belagavi", "Kalaburagi", "Davanagere", "Ballari", "Vijayapura", "Shivamogga", "Tumakuru", "Raichur", "Bidar", "Hosapete", "Hassan", "Gadag-Betageri", "Udupi", "Robertson Pet", "Bhadravati", "Chitradurga", "Kolar", "Mandya", "Chikmagalur", "Gangavati", "Bagalkot", "Ranebennuru", "Mahalingpur", "Terdal", "Jamkhandi", "Rabkavi Banhatti", "Bilgi", "Mudhol", "Kerur", "Badami", "Guledgudda", "Hungund", "Ilkal", "Nelamangala", "Dod Ballapur", "Devanahalli", "Hosakote", "Nipani", "Sadalgi", "Chikodi", "Athni", "Kudchi", "Raybag", "Mudalgi", "Konnur", "Gokak", "Sankeshwar", "Hukeri", "Khanapur", "Bail Hongal", "Saundatti-Yellamma", "Ramdurg", "Hoovina Hadagalli", "Kamalapuram", "Kampli", "Siruguppa", "Tekkalakote", "Sandur", "Kudligi", "Kotturu", "Basavakalyan", "Bhalki", "Aurad", "Homnabad", "Chitgoppa", "Indi", "Sindgi", "Basavana Bagevadi", "Muddebihal", "Talikota", "Gundlupet", "Chamarajanagar", "Yelandur", "Kollegal", "Hanur", "Gauribidanur", "Gudibanda", "Bagepalli", "Sidlaghatta", "Chintamani", "Sringeri", "Koppa", "Narasimharajapura", "Tarikere", "Birur", "Kadur", "Mudigere", "Molakalmuru", "Challakere", "Holalkere", "Hosdurga", "Hiriyur", "Mulki", "Mudbidri", "Ullal", "Bantval", "Beltangadi", "Puttur", "Sulya", "Alnavar", "Navalgund", "Annigeri", "Kalghatgi", "Kundgol", "Nargund", "Ron", "Gajendragarh", "Naregal", "Mulgund", "Shirhatti", "Lakshmeshwar", "Mundargi", "Aland", "Afzalpur", "Chincholi", "Sedam", "Chitapur", "Shahabad", "Wadi", "Jevargi", "Sakleshpur", "Belur", "Arsikere", "Alur", "Arkalgud", "Hole Narsipur", "Channarayapatna", "Shiggaon", "Bankapura", "Savanur", "Hangal", "Haveri", "Byadgi", "Hirekerur", "Madikeri", "Somvarpet", "Kushalnagar", "Virajpet", "Srinivaspur", "Malur", "Bangarapet", "Mulbagal", "Yelbarga", "Kushtagi", "Koppal", "Krishnarajpet", "Nagamangala", "Pandavapura", "Shrirangapattana", "Maddur", "Malavalli", "Piriyapatna", "Hunsur", "Krishnarajanagara", "Heggadadevankote", "Saragur", "Nanjangud", "Bannur", "Tirumakudal Narsipur", "Mudgal", "Lingsugur", "Devadurga", "Manvi", "Sindhnur", "Magadi", "Ramanagara", "Channapatna", "Kanakapura", "Jog Kargal", "Sagar", "Sorab", "Siralkoppa", "Shikarpur", "Hosanagara", "Tirthahalli", "Chiknayakanhalli", "Sira", "Pavagada", "Madhugiri", "Koratagere", "Gubbi", "Tiptur", "Turuvekere", "Kunigal", "Kundapura", "Saligram", "Karkal", "Dandeli", "Karwar", "Haliyal", "Yellapur", "Mundgod", "Sirsi", "Ankola", "Kumta", "Siddapur", "Honavar", "Bhatkal", "Shorapur", "Shahpur", "Gurmatkal", "Yadgir"],
                "Kerala": ["Thiruvananthapuram", "Kochi", "Kozhikode", "Kollam", "Thrissur", "Kannur", "Neyyattinkara", "Nedumangad", "Attingal", "Varkala", "Punalur", "Karunagappally", "Paravur", "Kottarakkara", "Thiruvalla", "Pathanamthitta", "Adoor", "Pandalam", "Alappuzha", "Kayamkulam", "Cherthala", "Mavelikkara", "Chengannur", "Haripad", "Kottayam", "Changanassery", "Pala", "Vaikom", "Ettumanoor", "Erattupetta", "Thodupuzha", "Kattappana", "Thrippunithura", "Thrikkakara", "Kalamassery", "Perumbavoor", "Aluva", "Muvattupuzha", "Kothamangalam", "North Paravur", "Angamaly", "Maradu", "Eloor", "Piravom", "Koothattukulam", "Irinjalakuda", "Kunnamkulam", "Chalakudy", "Chavakkad", "Guruvayur", "Wadakkancherry", "Kodungallur", "Palakkad", "Ottappalam", "Shornur", "Chittur-Thathamangalam", "Pattambi", "Cherpulassery", "Mannarkkad", "Malappuram", "Manjeri", "Kottakkal", "Perinthalmanna", "Nilambur", "Ponnani", "Tirur", "Tirurangadi", "Parappanangadi", "Tanur", "Kondotty", "Valanchery", "Vatakara", "Koyilandy", "Ramanattukara", "Feroke", "Payyoli", "Koduvally", "Mukkam", "Kalpetta", "Mananthavady", "Sultan Bathery", "Thalassery", "Payyanur", "Taliparamba", "Mattanur", "Koothuparamba", "Panoor", "Iritty", "Sreekandapuram", "Anthoor", "Kasaragod", "Kanhangad", "Nileshwaram"],
                "Madhya Pradesh": ["Indore", "Bhopal", "Jabalpur", "Gwalior", "Ujjain", "Sagar", "Dewas", "Satna", "Ratlam", "Rewa", "Murwara", "Katni", "Singrauli", "Burhanpur", "Khandwa", "Morena", "Bhind", "Chhindwara", "Guna", "Shivpuri", "Vidisha", "Chhatarpur", "Damoh", "Mandsaur", "Khargone", "Neemuch", "Pithampur", "Narmadapuram", "Itarsi", "Sehore", "Betul", "Seoni", "Datia", "Nagda", "Shajapur", "Dhar", "Mandideep", "Sheopur", "Tikamgarh", "Sanawad", "Panna", "Sironj", "Seoni-Malwa", "Sendhwa", "Mungaoli", "Maihar", "Khurai", "Sarangpur", "Waraseoni", "Multai", "Sanchi", "Mandla", "Narsinghgarh", "Narsinghpur", "Anuppur", "Ashoknagar", "Harda", "Sidhi", "Shahdol", "Umaria", "Agar", "Alirajpur", "Amla", "Ashta", "Badnagar", "Bina", "Dabra", "Gadarwara", "Jaora", "Kareli", "Karera", "Lahar", "Maheshwar", "Manasa", "Manawar", "Nowgong", "Pachmarhi", "Pipariya", "Raghogarh", "Sabalgarh", "Sihora", "Shujalpur", "Tarana", "Waidhan", "Mauganj", "Pandhurna"],
                "Maharashtra": ["Aamby Valley City", "Achalpur", "Ahmadnagar (Ahilyanagar)", "Ahmadpur", "Ajra", "Akalkot", "Akkalkuva", "Akluj", "Akola", "Akot", "Alandi", "Alibag", "Amalner", "Ambad", "Ambajogai", "Ambernath", "Amgaon", "Amravati", "Arvi", "Ashta", "Ashti", "Aurangabad (Chhatrapati Sambhajinagar)", "Ausa", "Badlapur", "Balapur", "Ballarpur", "Baramati", "Barshi", "Basmat", "Beed", "Bhadrawati", "Bhagur", "Bhandara", "Bhiwandi", "Bhokar", "Bhokardan", "Bhor", "Bhusawal", "Biloli", "Boisar", "Brahmapuri", "Buldana", "Chakan", "Chalisgaon", "Chandrapur", "Chandur Bazar", "Chandur Railway", "Chopda", "Dapoli", "Darwha", "Daryapur", "Dattapur Dhamangaon", "Daund", "Deglur", "Deolali Pravara", "Desaiganj", "Deulgaon Raja", "Dharangaon", "Dharur", "Dhule", "Digras", "Dondaicha-Warwade", "Erandol", "Faizpur", "Gadchiroli", "Gadhinglaj", "Gangapur", "Georai", "Ghatanji", "Gondia", "Hadgaon", "Hinganghat", "Hingoli", "Ichalkaranji", "Igatpuri", "Indapur", "Jalgaon", "Jalna", "Jamner", "Jaysingpur", "Jejuri", "Junnar", "Kagal", "Kaij", "Kalamb", "Kalameshwar", "Kallam", "Kamptee", "Kandhar", "Kannad", "Karad", "Karanja", "Karjat", "Katol", "Khamgaon", "Khapa", "Khed", "Khuldabad", "Kinwat", "Kolhapur", "Kopargaon", "Kurundvad", "Latur", "Lonar", "Lonavala", "Loha", "Mahad", "Malegaon", "Malkapur", "Malvan", "Manchar", "Manjlegaon", "Manmad", "Manwath", "Mehkar", "Mira-Bhayandar", "Mohpa", "Morshi", "Mowad", "Mudkhed", "Mukhed", "Mumbai", "Mumbai Suburban", "Murgud", "Murtijapur", "Nagbhid", "Nagpur", "Naldurg", "Nanded-Waghala", "Nandgaon", "Nandura", "Nandurbar", "Narsobawadi", "Nashik", "Navi Mumbai", "Nawapur", "Nilanga", "Omerga", "Osmanabad (Dharashiv)", "Pachora", "Paithan", "Palghar", "Pandharkawada", "Panhala", "Panvel", "Parbhani", "Parli", "Parola", "Partur", "Pathardi", "Pathri", "Pauni", "Pen", "Phaltan", "Pimpri-Chinchwad", "Pulgaon", "Pune", "Purna", "Pusad", "Rahata", "Rahuri", "Raigarh", "Rajgurunagar", "Rajura", "Ramtek", "Ratnagiri", "Raver", "Risod", "Roha", "Sakoli", "Sangamner", "Sangli", "Saswad", "Satana", "Satara", "Savda", "Sawantwadi", "Selu", "Shegaon", "Shendurjana Ghat", "Shirdi", "Shirpur", "Shirur", "Shrigonda", "Shrirampur", "Shrivardhan", "Sillod", "Sindkhed Raja", "Sindi", "Solapur", "Sonpeth", "Talode", "Talegaon Dabhade", "Telhara", "Thane", "Tirora", "Trimbak", "Tuljapur", "Tumsar", "Udgir", "Ulhasnagar", "Umarga", "Umarkhed", "Umred", "Uran", "Vadgaon Kasba", "Vaijapur", "Vasai-Virar", "Vengurla", "Wai", "Wanadongari", "Wani", "Warora", "Warud", "Washim", "Yavatmal", "Yawal" ],
                "Manipur": ["Andro", "Bishnupur", "Chingangbam Leikai", "Churachandpur", "Heingang", "Heirok", "Hill Town", "Imphal", "Jiribam", "Kakching", "Kakching Khunou", "Kangpokpi", "Khongman", "Khurai Sajor Leikai", "Kiyamgei", "Kshetrigao", "Kumbi", "Kwakta", "Laipham Siphai", "Lairikyengbam Leikai", "Lamjaotongba", "Lamlai", "Lamsang", "Langjing", "Lilong (Thoubal)", "Lilong (Imphal West)", "Luwangsangbam", "Mayang Imphal", "Moirang", "Moreh", "Nambol", "Naoriya Pakhanglakpa", "Ningthoukhong", "Oinam", "Porompat", "Rengkai", "Sagolband", "Samurou", "Sekmai Bazar", "Sikhong Sekmai", "Sugnu", "Takyel Mapal", "Tamenglong", "Thongju", "Thongkhong Laxmi Bazar", "Torban (Kshetri Leikai)", "Ukhrul", "Wangjing", "Wangoi", "Yairipok", "Zenhang Lamka" ],
                "Meghalaya": ["Shillong", "Tura", "Jowai", "Baghmara", "Williamnagar", "Resubelpara", "Nongpoh", "Nongstoin", "Mairang", "Sohra/Cherrapunji", "Mawlai", "Nongthymmai", "Madanrting", "Pynthorumkhrah", "Lawsohtun", "Mawpat", "Umpling", "Umlyngka", "Nongkseh", "Nongmynsong", "Umroi", "Dawki", "Mawsynram", "Khliehriat", "Mawkyrwat", "Ampati", "Bajengdoba", "Rarong", "Shallang", "Umsning", "Barnihat", "Ranikor", "Dalu" ],
                "Mizoram": ["Aizawl", "Bairabi", "Biate", "Champhai", "Darlawn", "Hnahthial", "Khawhai", "Khawzawl", "Kolasib", "Lawngtlai", "Lengpui", "Lunglei", "Mamit", "N. Kawnpui", "North Vanlaiphai", "Saiha", "Sairang", "Saitual", "Serchhip", "Thenzawl", "Tlabung", "Vairengte", "Zawlnuam"],
                "Nagaland": ["Aboi", "Aghunato", "Aichisagami", "Aitepyong", "Akhegwo", "Akuhaito", "Akuluto", "Alongkima", "Amahator", "Angphang", "Aochagalimi", "Asukukhwami", "Asuto", "Athibung", "Atoizu", "Baghty", "Baimho", "Bhandari", "Boaroami", "Borjan", "Botsa", "Chakhabama", "Changpang", "Changtongya", "Chare", "Chen", "Cheshorr", "Cheswezumi", "Chetheba", "Chiephobozou", "Chimakudi", "Chingmei", "Chingtang", "Chipoketami", "Chizami", "Chongliyimsen", "Chozuba", "Chuchu Yimbang", "Chuchuyimlang", "Chukitong", "Chümoukedima", "Chungtia", "Chunlika", "Dhansiripar", "Dimapur", "Diphupar", "Dzulake", "Englan", "Ghaspani", "Ghathashi", "Henima", "Hukpang", "Hunta", "Jakhama", "Jalukie", "Jotsema", "Kamahu", "Kanching", "Kanubari", "Keromichomi", "Kezocha", "Khelma", "Khensa", "Kherbari", "Khezhakeno", "Kikruma", "Kiphire", "Kitagha", "Kiusam", "Kivikhu", "Kiyekhu", "Kohima", "Kohima Village", "Kongan", "Kongtsung Toluba", "Kubolong", "Kuda", "Kudeh", "Kuhuboto", "Kulingmen", "Kuvukhu", "Lakema", "Lakhuti", "Lalongmi", "Lambodhar", "Lapa", "Laruri", "Lazami", "Lephori", "Litim", "Litsammi", "Lizatomi", "Longchem", "Longching", "Longkhim", "Longleng", "Longmatra", "Lozema", "Lukami", "Lungkam", "Lungsachung", "Mangkolemba", "Medziphema", "Meluri", "Mengujuma", "Merangkong", "Mezoma", "Mokokchung", "Molungyimsen", "Mon", "Naginimora", "Nachama", "Nerhema", "Niuland", "Noklak", "Noksen", "Peren", "Pfutsero", "Phek", "Phesama", "Phomching", "Pungro", "Puranabazar", "Rangapahar", "Rusoma", "Sangtam", "Sangsangyu", "Sanis", "Satakha", "Sechu Zubza", "Sekruzu", "Shamator", "Sitimi", "Suruhoto", "Tamlu", "Tenning", "Thonoknyu", "Tizit", "Tobu", "Tokiye", "Tseminyü", "Tsudikong", "Tuensang", "Tuli", "Touphema", "Viswema", "Wakching", "Wokha", "Zunheboto"],
                "Odisha": ["Bhubaneswar", "Cuttack", "Berhampur", "Rourkela", "Sambalpur", "Angul", "Anandapur", "Aska", "Balangir", "Balasore", "Barbil", "Bargarh", "Baripada", "Basudevpur", "Belpahar", "Bhadrak", "Bhanjanagar", "Bhawanipatna", "Biramitrapur", "Boudhgarh", "Brajarajnagar", "Byasanagar", "Choudwar", "Deogarh", "Dhenkanal", "Gunupur", "Hinjilicut", "Jagatsinghpur", "Jajpur", "Jaleswar", "Jatani", "Jeypore", "Jharsuguda", "Joda", "Kabisuryanagar", "Karanjia", "Kendrapara", "Keonjhar", "Khordha", "Koraput", "Malkangiri", "Nawarangpur", "Nayagarh", "Paradeep", "Paralakhemundi", "Patnagarh", "Pattamundai", "Phulbani", "Polasara", "Puri", "Rairangpur", "Rajgangpur", "Rayagada", "Sonepur", "Soro", "Sunabeda", "Sundargarh", "Talcher", "Titlagarh", "Agarpada", "Athagarh", "Athamallik", "Attabira", "Baliguda", "Balimela", "Balugaon", "Banpur", "Banki", "Barpali", "Basta", "Begunia", "Belaguntha", "Belapada", "Betnoti", "Bheden", "Bhuban", "Bijepur", "Binika", "Biramaharajpur", "Borigumma", "Bonai", "Buguda", "Burla", "Champua", "Chandabali", "Chatrapur", "Chhendipada", "Chikiti", "Dharamgarh", "Dhamnagar", "Digapahandi", "Dunguripali", "G. Udayagiri", "Ganjam", "Gopalpur", "Gudari", "Hirakud", "Hindol", "Jaipatna", "Junagarh", "Kamakhyanagar", "Kantabanji", "Kantamal", "Kantilo", "Kashinagar", "Kesinga", "Khallikote", "Khandapada", "Khariar", "Khariar Road", "Kodala", "Konark", "Kotpad", "Kuchinda", "Kukudakhandi", "Nilgiri", "Nimapada", "Nuapada", "Padampur", "Paikamal", "Pallahara", "Parjang", "Pipili", "Purushottampur", "Raikia", "Rambha", "Redhakhol", "Remuna", "Saintala", "Shergarh", "Simulia", "Sinapali", "Surada", "Tangi", "Tarbha", "Tusura", "Udala", "Umerkote"],
                "Punjab": ["Ludhiana", "Amritsar", "Jalandhar", "Patiala", "Bathinda", "S.A.S. Nagar (Mohali)", "Hoshiarpur", "Batala", "Moga", "Pathankot", "Abohar", "Malerkotla", "Khanna", "Phagwara", "Muktsar", "Barnala", "Rajpura", "Firozpur", "Kapurthala", "Sangrur", "Zirakpur", "Kharar", "Faridkot", "Fazilka", "Tarn Taran Sahib", "Gurdaspur", "Malout", "Sunam Udham Singh Wala", "Nabha", "Kot Kapura", "Mansa", "Mukerian", "Jagraon", "Gidderbaha", "Dera Bassi", "Dhuri", "Sirhind-Fatehgarh Sahib", "Jalalabad", "Rupnagar", "Samana", "Nawanshahr", "Bassi Pathana", "Amloh", "Gobindgarh", "Khamanon", "Zira", "Makhu", "Mallanwala Khass", "Talwandi Bhai", "Mudki", "Guru Har Sahai", "Sujanpur", "Dina Nagar", "Dhariwal", "Fatehgarh Churian", "Qadian", "Sri Hargobindpur", "Dera Baba Nanak", "Urmar Tanda", "Dasua", "Gardhiwala", "Hariana", "Sham Chaurasi", "Mahilpur", "Garhshankar", "Lohian Khass", "Shahkot", "Nakodar", "Goraya", "Phillaur", "Nurmahal", "Alawalpur", "Adampur", "Kartarpur", "Bhogpur", "Bhulath", "Begowal", "Dhilwan", "Sultanpur", "Machhiwara", "Samrala", "Payal", "Malaud", "Doraha", "Sahnewal", "Mullanpur Dakha", "Raikot", "Sardulgarh", "Bareta", "Budhlada", "Bhikhi", "Badhni Kalan", "Bagha Purana", "Dharamkot", "Bariwala", "Patran", "Ghagga", "Bhadson", "Sanaur", "Ghanaur", "Anandpur Sahib", "Nangal", "Chamkaur Sahib", "Morinda", "Kurali", "Naya Gaon", "Banur", "Ahmedgarh", "Bhawanigarh", "Longowal", "Cheema", "Dirba", "Lehragaga", "Moonak", "Khanauri", "Banga", "Rahon", "Balachaur", "Patti", "Khem Karan", "Arniwala Sheikh Subhan", "Mehraj", "Bhai Rupa", "Bhagta Bhai Ka", "Kot Shamir", "Lehra Mohabbat", "Kotha Guru", "Chaoke", "Mandi Kalan", "Rampura", "Balian Wali", "Nathana", "Kot Fatta", "Raman", "Maluka", "Sangat", "Talwandi Sabo", "Maur", "Handiaya", "Dhanaula", "Tapa", "Bhadaur", "Akalgarh", "Alhoran", "Amargarh", "Apra", "Aur", "Baba Bakala", "Baddowal", "Balongi", "Bhankharpur", "Bhattian", "Bhikhiwind", "Bhisiana", "Budha Theh", "Bungal", "Chachoki", "Chahal"],
                "Rajasthan": ["Ajmer", "Alwar", "Abu Road", "Antah", "Anupgarh", "Asind", "Amet", "Aklera", "Banswara", "Baran", "Barmer", "Bharatpur", "Bhilwara", "Bikaner", "Bundi", "Balotra", "Beawar", "Bandikui", "Bari", "Bari Sadri", "Begun", "Bhawani Mandi", "Bhinmal", "Bidasar", "Bilara", "Bissau", "Bagru", "Baggar", "Chittorgarh", "Churu", "Chhabra", "Chhapar", "Chirawa", "Chomu", "Chaksu", "Dausa", "Dholpur", "Dungarpur", "Deeg", "Didwana", "Deoli", "Deshnoke", "Degana", "Fatehpur", "Falna", "Fatehnagar", "Ganganagar", "Gangapur City", "Gulabpura", "Gajsinghpur", "Hanumangarh", "Hindaun", "Indragarh", "Itawa", "Jaipur", "Jaisalmer", "Jalore", "Jhalawar", "Jhunjhunu", "Jodhpur", "Jaitaran", "Jahazpur", "Jhalrapatan", "Jobner", "Kaman", "Kapasan", "Karauli", "Kekri", "Keshoraipatan", "Khairthal", "Kherli", "Khetri", "Kishangarh", "Kishangarh Renwal", "Kota", "Kotputli", "Kuchaman City", "Kuchera", "Kumher", "Kushalgarh", "Ladnu", "Lakheri", "Lalsot", "Losal", "Makrana", "Malpura", "Mandalgarh", "Mandawa", "Mangrol", "Merta City", "Mount Abu", "Mukandgarh", "Mundwa", "Nadbai", "Nagar", "Nagaur", "Nainwa", "Nasirabad", "Nathdwara", "Nawa", "Nawalgarh", "Neem-Ka-Thana", "Nimbahera", "Niwai", "Nohar", "Nokha", "Padampur", "Pali", "Parbatsar", "Phalodi", "Phulera", "Pilani", "Pilibanga", "Pindwara", "Pipar City", "Pirawa", "Pokaran", "Pratapgarh", "Pushkar", "Raisinghnagar", "Rajakhera", "Rajaldesar", "Rajgarh", "Rajsamand", "Ramganj Mandi", "Ramgarh", "Ratangarh", "Ratannagar", "Rawatbhata", "Rawatsar", "Reengus", "Sadri", "Sadulshahar", "Sagwara", "Salumbar", "Sambhar", "Sanchore", "Sangaria", "Sangod", "Sardarshahar", "Sarwar", "Sawai Madhopur", "Shahpura", "Sheoganj", "Sikar", "Sirohi", "Sojat", "Sri Madhopur", "Sujangarh", "Sumerpur", "Surajgarh", "Suratgarh", "Takhatgarh", "Taranagar", "Tijara", "Todabhim", "Todaraisingh", "Tonk", "Udaipur", "Udaipurwati", "Uniara", "Viratnagar", "Vijainagar"],
                "Sikkim": ["Gangtok", "Namchi", "Gyalshing", "Mangan", "Pakyong", "Soreng", "Jorethang", "Rangpo", "Singtam", "Nayabazar", "Upper Tadong", "Rhenock", "Ravangla", "Chungthang", "Lachen", "Lachung", "Pelling", "Legship", "Sombaria", "Dentam", "Melli", "Ranipool", "Dikchu", "Makha", "Khamdong", "Rongli", "Pedong", "Zuluk", "Yuksom", "Tashiding", "Bermoik", "Vajra", "Deorali", "Burtuk", "Sichey", "Majitar", "Mazitar", "Darap", "Rinchenpong", "Kaluk", "Hee", "Martam", "Ranka", "Rumtek", "Aritar", "Rorathang", "Duga", "Tarku", "Damthang", "Namthang", "Yangang", "Melli Bazar", "Rabongla", "Kewzing", "Borong", "Sangmoo", "Phensang", "Phodong", "Passingdang", "Dzongu", "Thangu", "Yumthang", "Gnathang", "Kupup", "Rongli", "Rolep", "Chujachen", "Regu", "Reshi", "Bermiok", "Uttarey", "Okhrey", "Hilley", "Ribdi", "Bhareng", "Chumbong", "Bakhim", "Arithang", "Tadong", "Amba", "Rishi", "Sakyong", "Kabi", "Tingchim", "Mangshila", "Sankalang"],
                "Tamil Nadu": ["Chennai", "Madurai", "Coimbatore", "Tiruchirappalli", "Salem", "Tirunelveli", "Tiruppur", "Erode", "Vellore", "Thoothukudi", "Dindigul", "Thanjavur", "Nagercoil", "Hosur", "Avadi", "Kumbakonam", "Cuddalore", "Kancheepuram", "Karur", "Sivakasi", "Tambaram", "Karaikudi", "Namakkal", "Pudukkottai", "Tiruvannamalai", "Ambattur", "Pallavaram", "Udhagamandalam", "Rajapalayam", "Srivilliputhur", "Pollachi", "Gudiyatham", "Vaniyambadi", "Ambur", "Nagapattinam", "Mayiladuthurai", "Sirkali", "Thiruvarur", "Mannargudi", "Tiruchengode", "Kumarapalayam", "Paramakudi", "Ramanathapuram", "Bodinayakanur", "Theni-Allinagaram", "Periyakulam", "Cumbum", "Pudukkottai", "Dharmapuri", "Krishnagiri", "Arkonam", "Ranipet", "Walajapet", "Arcot", "Tenkasi", "Sankarankovil", "Kadayanallur", "Puliyangudi", "Chengalpattu", "Maduranthakam", "Kallakurichi", "Tirupathur", "Arakkonam", "Sholingur", "Ambasamudram", "Vikramasingapuram", "Panruti", "Nellikuppam", "Virudhachalam", "Chidambaram", "Mettupalayam", "Valparai", "Sathyamangalam", "Bhavani", "Gobichettipalayam", "Dharapuram", "Kangeyam", "Udumalaipettai", "Palani", "Oddanchatram", "Kodaikanal", "Mettur", "Edappadi", "Attur", "Rasipuram", "Pattukkottai", "Adiramapattinam", "Tiruvarur", "Nagapattinam", "Vedaranyam", "Devakottai", "Sivaganga", "Manamadurai", "Aruppukkottai", "Virudhunagar", "Sattur", "Kovilpatti", "Kayalpattinam", "Tiruchendur", "Colachel", "Padmanabhapuram", "Kuzhithurai", "Kanniyakumari", "Harur", "Sankagiri", "Avinashi", "Perundurai", "Gavunthapadi", "Polur", "Chengam", "Sulur", "Mohanur", "Naravarikuppam", "Veppampattu", "Sriperumbudur", "Mamallapuram", "Thiruvaiyaru", "Yercaud", "Kalayarkoil", "Thirumayam", "Kotagiri", "Rameshwaram", "Velankanni", "Poombuhar", "Poompuhar", "Courtallam", "Srivaikuntam", "Gingee", "Tindivanam", "Viluppuram", "Kottakuppam", "Thalaivasal", "Vazhapadi", "Omalur", "Jalakkandapuram", "Mecheri", "Pennagaram", "Palacode", "Denkanikottai", "Bargur", "Uthangarai", "Pochampalli"],
                "Telangana": ["Hyderabad", "Warangal", "Nizamabad", "Karimnagar", "Khammam", "Ramagundam", "Mahabubnagar", "Mancherial", "Nalgonda", "Suryapet", "Siddipet", "Jagtial", "Miryalaguda", "Adilabad", "Nirmal", "Kamareddy", "Kothagudem", "Bodhan", "Sangareddy", "Vikarabad", "Jangaon", "Wanaparthy", "Gadwal", "Bhongir", "Sircilla", "Tandur", "Korutla", "Metpally", "Zaheerabad", "Bellampalle", "Kagaznagar", "Mahabubabad", "Bhadrachalam", "Manuguru", "Bhainsa", "Medak", "Bhupalpally", "Narayanpet", "Peddapalli", "Huzurnagar", "Kalwakurthy", "Nagarkurnool", "Banswada", "Dubbaka", "Gajwel", "Devarakonda", "Nakrekal", "Luxettipet", "Chennur", "Asifabad", "Ibrahimpatnam", "Kodad", "Parigi", "Armoor", "Melli", "Mandalgarh", "Parkal", "Narsampet", "Thorrur", "Maripeda", "Wyra", "Madhira", "Sathupalli", "Yellandu", "Aswaraopeta", "Kallur", "Vemulawada", "Huzurabad", "Jammikunta", "Choppadandi", "Husnabad", "Cheriyal", "Alair", "Mothkur", "Yadagirigutta", "Choutuppal", "Bhoodan Pochampally", "Station Ghanpur", "Wardhannapet", "Kesamudram", "Dornakal", "Sultanabad", "Manthani", "Khanapur", "Bheemgal", "Yellareddy", "Bichkunda", "Andole-Jogipet", "Narayankhed", "Sadasivpet", "Amangal", "Kothur", "Shadnagar", "Shankarpalli", "Chevella", "Atmakur", "Kothakota", "Pebbair", "Amarchinta", "Makhtal", "Kosgi", "Maddur", "Achampet", "Kollapur", "Haliya", "Nandikonda", "Chandur", "Chityal", "Thirumalagiri", "Mulugu", "Mudichintalapalle", "Aliabad", "Yellampet", "Cyberabad", "Malkajgiri"],
                "Tripura": ["Agartala", "Dharmanagar", "Udaipur", "Kailasahar", "Bishalgarh", "Teliamura", "Khowai", "Belonia", "Melaghar", "Mohanpur", "Ambassa", "Ranirbazar", "Santirbazar", "Kumarghat", "Sonamura", "Panisagar", "Amarpur", "Jirania", "Kamalpur", "Sabroom", "Jogendranagar", "Pratapgarh", "Badharghat", "Anandanagar", "Bankimnagar", "Briddhanagar", "Chandigarh", "Charipara", "Dewanpasa", "Dhwajnagar", "Dukli", "Fatikroy", "Fulkumari", "Gakulnagar", "Gakulpur", "Gandhigram", "Kalachhari", "Kanchanpur", "Lebachhara", "Madhuban", "Madhupur", "Manu", "Matarbari", "Narsingarh", "Radhakishorenagar", "Singarbil", "Taranagar", "Uttar Champamura", "Bishramganj", "Kathaliya", "Baxanagar", "Jampuijala", "Karbook", "Gandachera", "Longtarai Valley", "Salema", "Chawmanu", "Dumburnagar", "Raishyabari", "Kakraban", "Killa", "Ompi", "Silachari", "Tulashikhar", "Padmabil", "Kalyanpur", "Mungiakami", "Charilam", "Nalchar", "Pecharthal", "Gournagar", "Kadamtala", "Yuvarajnagar", "Dasda", "Jampuihill", "Laljuri", "Damchara", "Bakafa", "Jolaibari", "Hrishyamukh", "Rajnagar", "Bharat Chandra Nagar", "Satchand", "Rupaichari", "Poangbari"],
                "Uttar Pradesh": ["Lucknow", "Kanpur", "Ghaziabad", "Agra", "Meerut", "Varanasi", "Prayagraj", "Bareilly", "Aligarh", "Moradabad", "Saharanpur", "Gorakhpur", "Noida", "Firozabad", "Jhansi", "Muzaffarnagar", "Mathura", "Ayodhya", "Shahjahanpur", "Rampur", "Loni", "Maunath Bhanjan", "Hapur", "Etawah", "Mirzapur", "Bulandshahr", "Sambhal", "Amroha", "Hardoi", "Fatehpur", "Raebareli", "Orai", "Sitaur", "Bahraich", "Modinagar", "Unnao", "Jaunpur", "Lakhimpur", "Hathras", "Banda", "Pilibhit", "Greater Noida", "Khurja", "Gonda", "Mainpuri", "Lalitpur", "Etah", "Deoria", "Ghazipur", "Sultanpur", "Azamgarh", "Bijnor", "Sahaswan", "Basti", "Chandausi", "Akbarpur", "Mubarakpur", "Tanda", "Greater Noida", "Shikohabad", "Shamli", "Baraut", "Khair", "Khurja", "Kasganj", "Kalyan Singh Nagar", "Atrauli", "Dibai", "Gangiri", "Behat", "Nanauta", "Sarsawa", "Gangoh", "Nakur", "Deoband", "Chhutmalpur", "Kandhla", "Kairana", "Thana Bhawan", "Jalallabad", "Nanpara", "Risiya Bazar", "Jarwal", "Bhinga", "Ikauna", "Balrampur", "Tulsipur", "Pachperwa", "Utraula", "Naugarh", "Bansi", "Itwa", "Barhni", "Shohratgarh", "Maharajganj", "Nautanwa", "Nichlaul", "Anandnagar", "Siswa Bazar", "Kushinagar", "Padrauna", "Hata", "Kasaya", "Sewarhi", "Ramkola", "Deoria", "Gaura Barhaj", "Rudrapur", "Salempur", "Lar", "Bhatpar Rani", "Ghazipur", "Zamania", "Mohammadabad", "Saidpur", "Dildarnagar", "Ballia", "Rasra", "Bansdih", "Reoti", "Sikanderpur", "Belthara Road", "Manayar", "Sahatwar", "Mughalsarai", "Pt. Deen Dayal Upadhyaya Nagar", "Chandauli", "Chakia", "Robertsganj", "Obra", "Renukoot", "Chopand", "Dudhi", "Mirzapur", "Ahraura", "Chunar", "Kachhwa", "Bhadohi", "Gopiganj", "Suriyawan", "Khamaria", "Nai Bazar", "Jaunpur", "Shahganj", "Machhlishahr", "Mariyahu", "Kerakat", "Zafarabad", "Allahabad", "Prayagraj", "Phulpur", "Handia", "Sirsa", "Mau Aima", "Bharatganj", "Lal Gopalganj", "Shankargarh", "Pratapgarh", "Bela Pratapgarh", "Kunda", "Manikpur", "Patti", "Antu", "Kaushambi", "Manjhanpur", "Bharwari", "Sirathu", "Karari", "Ajhuwa", "Chitrakoot", "Karwi", "Rajapur", "Manikpur Sarhat", "Mau", "Banda", "Atarra", "Baberu", "Naraini", "Tindwari", "Hamirpur", "Rath", "Maudaha", "Sumerpur", "Kurara", "Mahoba", "Charkhari", "Kulpahar", "Kabrai", "Jalaun", "Orai", "Konch", "Kalpi", "Madhogarh", "Jhansi", "Barua Sagar", "Mauranipur", "Samthar", "Chirgaon", "Erich", "Lalitpur", "Mahroni", "Talbehat", "Pali", "Ayodhya", "Faizabad", "Rudauli", "Goshain-Ganj", "Bhikapur", "Ambedkar Nagar", "Akbarpur", "Tanda", "Jalalpur", "Baskhari", "Sultanpur", "Kadipur", "Musafirkhana", "Amethi", "Gauriganj", "Jais", "Barabanki", "Nawabganj", "Zaidpur", "Dariyabad", "Fatehpur", "Haidergarh", "Ramnagar"],
                "Uttarakhand": ["Dehradun", "Haridwar", "Haldwani", "Rishikesh", "Roorkee", "Rudrapur", "Kashipur", "Kotdwar", "Srinagar", "Almora", "Pithoragarh", "Mussoorie", "Nainital", "Ramnagar", "Manglaur", "Jaspur", "Kichha", "Bhowali", "Joshimath", "Pauri", "Tehri", "Uttarkashi", "Bageshwar", "Champawat", "Rudraprayag", "Gopeshwar", "Laksar", "Vikasnagar", "Doiwala", "Herbertpur", "Khatima", "Sitarganj", "Tanakpur", "Lohaghat", "Didihat", "Dharchula", "Chamba", "Muni Ki Reti", "Karnaprayag", "Gauchar", "Barkot", "Chinyalisaur", "Purola", "Gadarpur", "Bazpur", "Sultanpur", "Lalkuan", "Bhimtal", "Kaladhungi", "Ranikhet", "Chiliyanaula", "Dwarahat", "Chaukhutia", "Bhikiyasain", "Kapkot", "Garur", "Banbasa", "Pati", "Badrinath", "Kedarnath", "Gangotri", "Yamunotri", "Gairsain", "Nandprayag", "Pokhari", "Tharali", "Pipalkoti", "Nandanagar", "Selaqui", "Dhandera", "Imlikhera", "Padligurjar", "Bhagwanpur", "Piran Kaliyar", "Shivalik Nagar", "Jhabreda", "Landhaura", "Swargashram", "Satpuli", "Dogadda", "Thalisain", "Gangolihat", "Berinag", "Munsyari", "Augustmuni", "Tilwara", "Ukhimath", "Guptkashi", "Narendranagar", "Devprayag", "Gaja", "Ghansali", "Lambgaun", "Chamiyala", "Tapovan", "Mahuakheraganj", "Mahuwadawara", "Kelakheda", "Dineshpur", "Shaktigarh", "Nanankmatta", "Gularbhoj", "Nagla", "Lalpur", "Garhinegi", "Seroli Kalan"],
                "West Bengal": ["Kolkata", "Howrah", "Asansol", "Durgapur", "Siliguri", "Bidhannagar", "Chandannagar", "Alipurduar", "Arambagh", "Ashoknagar Kalyangarh", "Baduria", "Baharampur", "Baidyabati", "Bally", "Balurghat", "Bangaon", "Bankura", "Bansberia", "Baranagar", "Barasat", "Bardhaman", "Barrackpore", "Baruipur", "Basirhat", "Beldanga", "Bhadreswar", "Bhatpara", "Birnagar", "Bishnupur", "Bolpur", "Budge Budge", "Buniadpur", "Chakdaha", "Champdani", "Chandrakona", "Contai", "Dainhat", "Dalkhola", "Dankuni", "Darjeeling", "Dhulian", "Dhupguri", "Diamond Harbour", "Dinhata", "Domkal", "Dubrajpur", "Dum Dum", "Egra", "English Bazar", "Falakata", "Gangarampur", "Garulia", "Gayespur", "Ghatal", "Gobardanga", "Guskara", "Habra", "Haldia", "Haldibari", "Halisahar", "Haringhata", "Hugli-Chuchura", "Islampur", "Jalpaiguri", "Jangipur", "Jaynagar Majilpur", "Jhalda", "Jhargram", "Jiaganj-Azimganj", "Kaliaganj", "Kalimpong", "Kalna", "Kalyani", "Kamarhati", "Kandi", "Kanchrapara", "Kharagpur", "Kharar", "Khardah", "Khirpai", "Koch Bihar", "Konnagar", "Krishnanagar", "Kumarghat", "Kurseong", "Lalgola", "Madhyamgram", "Maheshtala", "Mal", "Mekliganj", "Memari", "Midnapore", "Mirik", "Murshidabad", "Nabadwip", "Naihati", "Nalhati", "New Barrackpore", "New Town", "North Barrackpore", "North Dum Dum", "Old Malda", "Panihati", "Panskura", "Pujali", "Purulia", "Raghunathpur", "Raiganj", "Rajpur Sonarpur", "Ramjibanpur", "Ramnagar", "Rampurhat", "Ranaghat", "Raniganj", "Rishra", "Sainthia", "Santipur", "Serampore", "Sonamukhi", "South Dum Dum", "Suri", "Taki", "Tamluk", "Tarakeswar", "Taherpur", "Titagarh", "Tufanganj", "Uluberia", "Uttarpara Kotrung", "Canning", "Kakdwip", "Tehatta", "Bagnan", "Domzur", "Andul", "Amtala", "Khatra", "Gajol", "Bakshirhat", "Thakurnagar", "Tarapith", "Mollarpur", "Moynaguri"],
                  "Andaman & Nicobar islands":["Sri Vijaya Puram", "Port Blair", "Bambooflat", "Garacharma", "Prothrapur", "Bakultala", "Mayabunder", "Diglipur", "Rangat", "Car Nicobar", "Campbell Bay", "Havelock", "Swaraj Dweep", "Neil Island", "Shaheed Dweep", "Ferrargunj", "Little Andaman", "Hut Bay", "Nancowry", "Kamorta", "Katchal", "Teressa", "Choura", "Long Island", "Baratang", "Kadamtala", "Kalighat", "Billiground", "Chatham", "Hope Town", "Wandoor", "Great Nicobar", "Indira Point"],
                "Chandigarh":["Chandigarh", "Mani Majra", "Burail", "Kajheri", "Dadu Majra", "Maloya", "Palsora", "Badheri", "Buterla", "Attawa", "Dhanas", "Sarangpur", "Khuda Alisher", "Khuda Lahora", "Khuda Jassu", "Kaimbwala", "Kishangarh", "Mauli Jagran", "Daria", "Raipur Kalan", "Raipur Khurd", "Makhan Majra", "Behlana", "Hallo Majra", "Industrial Area Phase I", "Industrial Area Phase II", "IT Park", "Sukhna Enclave", "Modern Housing Complex", "Vikas Nagar", "Shivalik Enclave", "Indira Colony", "Bapu Dham Colony", "Ram Darbar", "Sanjay Colony", "Shahpur", "Nizampur Kumbra", "Faidan Burail"],
                "Jammu & Kashmir":["Srinagar", "Jammu", "Anantnag", "Baramulla", "Udhampur", "Sopore", "Kathua", "Samba", "Reasi", "Rajouri", "Poonch", "Doda", "Ramban", "Kishtwar", "Kulgam", "Pulwama", "Shopian", "Budgam", "Ganderbal", "Bandipora", "Kupwara", "Katra", "Bijbehara", "Pampore", "Hindaun", "Akhnoor", "R.S. Pura", "Bishnah", "Arnia", "Jourian", "Khour", "Gho Manhasan", "Jammu Cantt", "Badami Bagh Cantt", "Parole", "Lakhanpur", "Hiranagar", "Billawar", "Basohli", "Chenani", "Ramnagar", "Kud", "Batote", "Banihal", "Nowshehra", "Sunderbani", "Thanamandi", "Surankote", "Uri", "Pattan", "Kunzer", "Gulmarg", "Watragam", "Magam", "Beerwah", "Khansahib", "Chadura", "Charar-i-Sharief", "Handwara", "Tral", "Awantipora", "Khrew", "Hajin", "Sumbal", "Qazigund", "Duru Verinag", "Achabal", "Kokernag", "Mattan", "Seer Hamdan", "Aishmuquam", "Shangus", "Arwani", "Frisal", "Yaripora", "Quimoh", "Ashmuji Khalsa", "Mehmood Pora", "Devsar", "Bari Brahmana", "Vijaypur", "Ramgarh", "Saffapora", "Pahalgam", "Bhaderwah", "Kargil", "Leh"],
                "Dadra and Nagar Haveli":["Silvassa", "Amli", "Dadra", "Naroli", "Masat", "Rakholi", "Samarvarni", "Kilwani", "Kharadpada", "Dapada", "Khanvel", "Randha", "Sayali", "Galonda", "Amboli", "Kherdi", "Surangi", "Dudhani", "Mandoni", "Sindoni", "Vasona", "Rakholi", "Athal", "Khadoli", "Velugam", "Karchond", "Bedpa", "Luhari", "Tighra", "Demni"],
                "Daman and Diu":["Daman", "Diu", "Nani Daman", "Moti Daman", "Ghoghla", "Dadhel", "Kachigam", "Kadaiya", "Dunetha", "Bhimpore", "Marwad", "Vanakbara", "Bhucharvada", "Saudwadi", "Zolawadi", "Fudam", "Nagoa", "Dholar", "Magarwada", "Pariyari", "Damanwada", "Jampore", "Devka", "Varkund", "Dalwada", "Janivankad", "Ambawadi", "Bhenslore", "Marwad", "Katheria", "Kunta", "Ringanwada", "Somnath", "Zari", "Dangarwadi"],
                "Ladhak":["Daman", "Diu", "Nani Daman", "Moti Daman", "Ghoghla", "Dadhel", "Kachigam", "Kadaiya", "Dunetha", "Bhimpore", "Marwad", "Vanakbara", "Bhucharvada", "Saudwadi", "Zolawadi", "Fudam", "Nagoa", "Dholar", "Magarwada", "Pariyari", "Damanwada", "Jampore", "Devka", "Varkund", "Dalwada", "Janivankad", "Ambawadi", "Bhenslore", "Katheria", "Kunta", "Ringanwada", "Somnath", "Zari", "Dangarwadi", "Bhamati", "Deva Pardi"],
                "Lakshadweep":["Kavaratti", "Agatti", "Minicoy", "Amini", "Andrott", "Kadmat", "Kalpeni", "Kiltan", "Chetlat", "Bitra", "Bangaram", "Thinnakara", "Suheli", "Cheriyam", "Pittti", "Viringili"],
                "Puducherry":["Puducherry", "Oulgaret", "Karaikal", "Mahe", "Yanam", "Ariyankuppam", "Villianur", "Kurumbapet", "Manaveli", "Bahour", "Nettapakkam", "Mannadipet", "Thirunallar", "Neravy", "Nedungadu", "Kottucherry", "T.R. Pattinam", "Muthialpet", "Nellithope", "Mudaliarpet", "Reddiarpalayam", "Lawspet", "Kalapet", "Ariyur", "Thavalakuppam", "Abishegapakkam", "Kirumampakkam", "Madagadipet", "Thirubuvanai", "Kunichempet", "Sedarapet", "Pandakkal", "Palloor", "Chalakara", "Achenkas", "Moolakadavu", "Mettur", "Kanuvapet", "Odiampet", "Sultanpet", "Thiruvandarkoil", "Kottaimedu", "Sellipet", "Kizhur", "Mangalam", "Uruvaiyar", "Thirukanji"]
           
    };
    

            /* AUTO LOCATION */
            window.addEventListener('load', function () {
                if (navigator.geolocation) {
                    navigator.geolocation.getCurrentPosition(function (pos) {
                        document.getElementById('reg_lat').value = pos.coords.latitude;
                        document.getElementById('reg_lng').value = pos.coords.longitude;
                    });
                }
            });

            /* STATE → CITY DROPDOWN + SELECT2 INIT */
            $(document).ready(function () {
                $("#state").select2({
                    placeholder: "Select / search state",
                    width: '100%'
                });

                $("#city").select2({
                    placeholder: "Select / search city",
                    width: '100%'
                });

                $("#state").on("change", function () {
                    var cities = indiaData[this.value] || [];
                    $("#city").empty().trigger('change');

                    var cityOptions = [];
                    for (var i = 0; i < cities.length; i++) {
                        cityOptions.push(new Option(cities[i], cities[i], false, false));
                    }
                    $("#city").append(cityOptions).trigger('change');
                });
            });
        </script>

        <%
            String error = request.getParameter("error");
            if ("exists".equals(error)) {
        %>
        <script>
            window.addEventListener('DOMContentLoaded', function () {
                if (confirm("User already registered!\nGo to login page?")) {
                    window.location.href = "login.jsp";
                }
            });
        </script>
        <%
            }
        %>
    </head>
    <body>

        <!-- Top bar -->
        <header class="header">
            <div class="header-left">
                <img src="https://cdn-icons-png.flaticon.com/512/2967/2967350.png" alt="Police Icon">
                <div>
                    <div class="header-title">Online FIR Portal</div>
                    <div class="header-subtitle">Secure user registration</div>
                </div>
            </div>
        </header>

        <!-- Main centered card -->
        <div class="page-wrapper">
            <div class="card">
                <div class="card-header">
                    <h2>User Registration</h2>
                    <p>
                        Create your account to file FIRs and track complaint status online.
                        Already registered?
                        <a href="login.jsp">Login here</a>
                    </p>
                </div>

                <div class="section-title">Personal details</div>

                <form action="register" method="post" novalidate>
                    <!-- Hidden geo fields -->
                    <input type="hidden" name="reg_lat" id="reg_lat">
                    <input type="hidden" name="reg_lng" id="reg_lng">

                    <div class="row">
                        <!-- Name -->
                        <div class="form-group col-full">
                            <label for="name" class="form-label">Full Name</label>
                            <input type="text"
                                   id="name"
                                   name="name"
                                   class="form-control"
                                   pattern="^[A-Za-z ]+$"
                                   placeholder="Enter your full name"
                                   required>
                        </div>

                        <!-- Email -->
                        <div class="form-group col-full">
                            <label for="email" class="form-label">Email</label>

                            <div style="display:flex; gap:8px;">
                                <input type="email"
                                       id="email"
                                       name="email"
                                       class="form-control"
                                       placeholder="you@example.com"
                                       required>

                                <button type="button"
                                        onclick="sendOTP()"
                                        style="padding:8px 12px;
                                        border:none;
                                        border-radius:6px;
                                        background:#2563eb;
                                        color:white;
                                        cursor:pointer;">
                                    Send OTP
                                </button>
                            </div>

                            <div id="otpSection" style="display:none; margin-top:10px;">
                                <input type="text"
                                       id="otpInput"
                                       placeholder="Enter OTP"
                                       class="form-control"
                                       style="margin-top:6px;">

                                <button type="button"
                                        onclick="verifyOTP()"
                                        style="margin-top:8px;
                                        padding:6px 10px;
                                        border:none;
                                        border-radius:6px;
                                        background:green;
                                        color:white;
                                        cursor:pointer;">
                                    Verify OTP
                                </button>

                                <div id="otpMessage" style="margin-top:6px; font-size:12px;"></div>
                            </div>
                        </div>


                        <!-- Mobile -->
                        <div class="form-group col-half">
                            <label for="contact" class="form-label">
                                Mobile Number <span class="label-caption">(10 digits)</span>
                            </label>
                            <input type="text"
                                   id="contact"
                                   name="contact"
                                   class="form-control"
                                   maxlength="10"
                                   pattern="^[6-9][0-9]{9}$"
                                   
                                   oninput="validateMobile()"
                                   required>
                            <div id="mobileError" class="error-text"></div>
                        </div>

                        <!-- PIN -->
                        <div class="form-group col-half">
                            <label for="pin" class="form-label">
                                PIN Code <span class="label-caption">(6 digits)</span>
                            </label>
                            <input type="text"
                                   id="pin"
                                   name="pin"
                                   class="form-control"
                                   pattern="^[1-9][0-9]{5}$"
                                  
                                   required>
                        </div>

                        <!-- State -->
                        <div class="form-group col-half">
                            <label for="state" class="form-label">State</label>
                            <select id="state"
                                    name="state"
                                    class="form-control"
                                    required>
                                <option value="">Select State</option>
                                <%
                                    String[] states = {
                                        "Andhra Pradesh", "Arunachal Pradesh", "Assam", "Bihar", "Chhattisgarh", "Delhi", "Goa", "Gujarat",
                                        "Haryana", "Himachal Pradesh", "Jharkhand", "Karnataka", "Kerala", "Madhya Pradesh",
                                        "Maharashtra", "Manipur", "Meghalaya", "Mizoram", "Nagaland", "Odisha", "Punjab", "Rajasthan",
                                        "Sikkim", "Tamil Nadu", "Telangana", "Tripura", "Uttar Pradesh", "Uttarakhand", "West Bengal" , "Andaman & Nicobar islands", "Chandigarh","Jammu & Kashmir","Dadra and Nagar Haveli",
                                        "Daman and Diu","Ladhak","Lakshadweep","Puducherry"
                                    };
                                    for (String s : states) {
                                %>
                                <option value="<%= s%>"><%= s%></option>

                                <% }%>
                            </select>
                        </div>

                        <!-- City -->
                        <div class="form-group col-half">
                            <label for="city" class="form-label">City</label>
                            <select id="city"
                                    name="city"
                                    class="form-control"
                                    required>
                                <option value="">Select City</option>
                            </select>
                        </div>
                    </div>

                    <div class="section-title">Security credentials</div>

                    <div class="row">
                        <!-- Password -->
                        <div class="form-group col-full">
                            <label for="password" class="form-label">
                                Password
                                <span class="label-caption">Min 8 chars, with A–Z, a–z, 0–9 &amp; symbol</span>
                            </label>
                            <input type="password"
                                   id="password"
                                   name="password"
                                   class="form-control"
                                   oninput="validatePassword()"
                                   pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{8,}$"
                                   placeholder="Create a strong password"
                                   required>
                            <div id="passError" class="error-text"></div>
                        </div>

                        <!-- Confirm Password -->
                        <div class="form-group col-full">
                            <label for="cpassword" class="form-label">Confirm Password</label>
                            <input type="password"
                                   id="cpassword"
                                   name="cpassword"
                                   class="form-control"
                                   placeholder="Re-type your password"
                                   oninput="validateConfirmPassword()"
                                   required>
                            <div id="cpassError" class="error-text"></div>
                        </div>
                    </div>

                    <button type="submit" class="btn-primary">
                        <i class="fa-solid fa-user-plus"></i>
                        Create account
                    </button>

                    <div class="form-note">
                        By creating an account, you agree to comply with applicable laws.
                        Providing false information may result in legal action.
                    </div>
                </form>
            </div>
        </div>

    </body>
</html>