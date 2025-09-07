<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Student Application Form</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #e6f3ff;
                margin: 0;
                padding: 20px;
            }

            .form-container {
                max-width: 800px;
                margin: 0 auto;
                background-color: white;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            }

            h1 {
                text-align: center;
                color: #333;
                margin-bottom: 30px;
            }

            .form-section {
                margin-bottom: 25px;
            }

            .form-section h3 {
                color: #2c5aa0;
                border-bottom: 2px solid #2c5aa0;
                padding-bottom: 5px;
                margin-bottom: 15px;
            }

            .form-row {
                display: flex;
                gap: 20px;
                margin-bottom: 15px;
            }

            .form-group {
                flex: 1;
            }

            .form-group label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
                color: #333;
            }

            .form-group input,
            .form-group select,
            .form-group textarea {
                width: 100%;
                padding: 8px;
                border: 1px solid #ddd;
                border-radius: 4px;
                font-size: 14px;
            }

            .form-group textarea {
                height: 80px;
                resize: vertical;
            }

            .constraint {
                font-size: 12px;
                color: #666;
                font-style: italic;
            }

            .date-group {
                display: flex;
                gap: 10px;
            }

            .date-group select {
                flex: 1;
            }

            .radio-group {
                display: flex;
                gap: 20px;
                margin-top: 5px;
            }

            .radio-group label {
                display: flex;
                align-items: center;
                font-weight: normal;
            }

            .radio-group input[type="radio"] {
                width: auto;
                margin-right: 5px;
            }

            .checkbox-group {
                display: flex;
                flex-wrap: wrap;
                gap: 15px;
                margin-top: 5px;
            }

            .checkbox-group label {
                display: flex;
                align-items: center;
                font-weight: normal;
            }

            .checkbox-group input[type="checkbox"] {
                width: auto;
                margin-right: 5px;
            }

            .qualification-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 10px;
            }

            .qualification-table th,
            .qualification-table td {
                border: 1px solid #ddd;
                padding: 8px;
                text-align: left;
            }

            .qualification-table th {
                background-color: #f5f5f5;
                font-weight: bold;
            }

            .qualification-table input {
                width: 100%;
                border: none;
                padding: 5px;
            }

            .button-group {
                text-align: center;
                margin-top: 30px;
            }

            .button-group button {
                padding: 12px 30px;
                margin: 0 10px;
                border: none;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
            }

            .submit-btn {
                background-color: #4CAF50;
                color: white;
            }

            .submit-btn:hover {
                background-color: #45a049;
            }

            .reset-btn {
                background-color: #f44336;
                color: white;
            }

            .reset-btn:hover {
                background-color: #da190b;
            }
        </style>
    </head>

    <body>
        <div class="form-container">
            <h1>Student Application Form</h1>

            <form action="registration-form" name="formDangKy" method="GET">
                <!-- Personal Information Section -->
                <div class="form-section">
                    <h3>Personal Information</h3>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="firstName">First name:</label>
                            <input type="text" id="firstName" name="firstName" maxlength="30" pattern="[a-zA-Z\s]+"
                                required>
                            <div class="constraint">(max 30 characters a-z and A-Z)</div>
                        </div>
                        <div class="form-group">
                            <label for="lastName">Last name:</label>
                            <input type="text" id="lastName" name="lastName" maxlength="30" pattern="[a-zA-Z\s]+"
                                required>
                            <div class="constraint">(max 30 characters a-z and A-Z)</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Date of birth:</label>
                            <div class="date-group">
                                <select name="day" required>
                                    <option value="">Day</option>
                                    <% for(int i=1; i <=31; i++) { %>
                                        <option value="<%= i %>">
                                            <%= i %>
                                        </option>
                                        <% } %>
                                </select>
                                <select name="month" required>
                                    <option value="">Month</option>
                                    <option value="1">January</option>
                                    <option value="2">February</option>
                                    <option value="3">March</option>
                                    <option value="4">April</option>
                                    <option value="5">May</option>
                                    <option value="6">June</option>
                                    <option value="7">July</option>
                                    <option value="8">August</option>
                                    <option value="9">September</option>
                                    <option value="10">October</option>
                                    <option value="11">November</option>
                                    <option value="12">December</option>
                                </select>
                                <select name="year" required>
                                    <option value="">Year</option>
                                    <% for(int i=2024; i>= 1950; i--) { %>
                                        <option value="<%= i %>">
                                            <%= i %>
                                        </option>
                                        <% } %>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="email">Email:</label>
                            <input type="email" id="email" name="email" required>
                        </div>
                        <div class="form-group">
                            <label for="mobileNumber">Mobile number:</label>
                            <input type="tel" id="mobileNumber" name="mobileNumber" pattern="[0-9]{10}" maxlength="10"
                                required>
                            <div class="constraint">(10 digit number)</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Gender:</label>
                            <div class="radio-group">
                                <label>
                                    <input type="radio" name="gender" value="Male" required>
                                    Male
                                </label>
                                <label>
                                    <input type="radio" name="gender" value="Female" required>
                                    Female
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="address">Address:</label>
                            <textarea id="address" name="address" required></textarea>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="city">City:</label>
                            <input type="text" id="city" name="city" maxlength="30" pattern="[a-zA-Z\s]+" required>
                            <div class="constraint">(max 30 characters a-z and A-Z)</div>
                        </div>
                        <div class="form-group">
                            <label for="pinCode">Pin code:</label>
                            <input type="text" id="pinCode" name="pinCode" pattern="[0-9]{6}" maxlength="6" required>
                            <div class="constraint">(6 digit number)</div>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="state">State:</label>
                            <input type="text" id="state" name="state" maxlength="30" pattern="[a-zA-Z\s]+" required>
                            <div class="constraint">(max 30 characters a-z and A-Z)</div>
                        </div>
                        <div class="form-group">
                            <label for="country">Country:</label>
                            <input type="text" id="country" name="country" value="India" readonly>
                        </div>
                    </div>
                </div>

                <!-- Hobbies Section -->
                <div class="form-section">
                    <h3>Hobbies</h3>
                    <div class="checkbox-group">
                        <label>
                            <input type="checkbox" name="hobbies" value="Drawing">
                            Drawing
                        </label>
                        <label>
                            <input type="checkbox" name="hobbies" value="Singing">
                            Singing
                        </label>
                        <label>
                            <input type="checkbox" name="hobbies" value="Dancing">
                            Dancing
                        </label>
                        <label>
                            <input type="checkbox" name="hobbies" value="Sketching">
                            Sketching
                        </label>
                        <label>
                            <input type="checkbox" name="hobbies" value="Others" id="othersHobby">
                            Others
                        </label>
                    </div>
                    <div class="form-group" style="margin-top: 10px;">
                        <input type="text" id="otherHobby" name="otherHobby" placeholder="Specify other hobby"
                            style="display: none;">
                    </div>
                </div>

                <!-- Qualification Section -->
                <div class="form-section">
                    <h3>Qualification</h3>
                    <table class="qualification-table">
                        <thead>
                            <tr>
                                <th>Sl.No.</th>
                                <th>Examination</th>
                                <th>Board</th>
                                <th>Percentage</th>
                                <th>Year of Passing</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>1</td>
                                <td>Class X</td>
                                <td><input type="text" name="classXBoard" maxlength="10"></td>
                                <td><input type="number" name="classXPercentage" step="0.01" min="0" max="100"></td>
                                <td><input type="number" name="classXYear" min="1950" max="2024"></td>
                            </tr>
                            <tr>
                                <td>2</td>
                                <td>Class XII</td>
                                <td><input type="text" name="classXIIBoard" maxlength="10"></td>
                                <td><input type="number" name="classXIIPercentage" step="0.01" min="0" max="100"></td>
                                <td><input type="number" name="classXIIYear" min="1950" max="2024"></td>
                            </tr>
                            <tr>
                                <td>3</td>
                                <td>Graduation</td>
                                <td><input type="text" name="graduationBoard" maxlength="10"></td>
                                <td><input type="number" name="graduationPercentage" step="0.01" min="0" max="100"></td>
                                <td><input type="number" name="graduationYear" min="1950" max="2024"></td>
                            </tr>
                            <tr>
                                <td>4</td>
                                <td>Masters</td>
                                <td><input type="text" name="mastersBoard" maxlength="10"></td>
                                <td><input type="number" name="mastersPercentage" step="0.01" min="0" max="100"></td>
                                <td><input type="number" name="mastersYear" min="1950" max="2024"></td>
                            </tr>
                        </tbody>
                    </table>
                    <div class="constraint" style="margin-top: 5px;">
                        (10 char max) for Board, (upto 2 decimal) for Percentage
                    </div>
                </div>

                <!-- Course Application Section -->
                <div class="form-section">
                    <h3>Course applies for</h3>
                    <div class="radio-group">
                        <label>
                            <input type="radio" name="courseApplied" value="BCA" required>
                            BCA
                        </label>
                        <label>
                            <input type="radio" name="courseApplied" value="B.Com" required>
                            B.Com
                        </label>
                        <label>
                            <input type="radio" name="courseApplied" value="B.Sc" required>
                            B.Sc
                        </label>
                        <label>
                            <input type="radio" name="courseApplied" value="B.A" required>
                            B.A
                        </label>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="button-group">
                    <button type="submit" class="submit-btn">Submit</button>
                    <button type="reset" class="reset-btn">Reset</button>
                </div>
            </form>
        </div>

        <script>
            // Show/hide other hobby input based on checkbox
            document.getElementById('othersHobby').addEventListener('change', function () {
                const otherHobbyInput = document.getElementById('otherHobby');
                if (this.checked) {
                    otherHobbyInput.style.display = 'block';
                    otherHobbyInput.required = true;
                } else {
                    otherHobbyInput.style.display = 'none';
                    otherHobbyInput.required = false;
                    otherHobbyInput.value = '';
                }
            });
        </script>
    </body>

    </html>