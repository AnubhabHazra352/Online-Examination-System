<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Exam.aspx.cs" Inherits="OnlineExaminationSystem.Student.Exam" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Exam</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            margin: 0;
            padding: 0;
        }

        .exam-container {
            display: flex;
            width: 95%;
            max-width: 1000px;
            margin: 50px auto;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        /* LEFT PANEL */
        .question-panel {
            flex: 2;
            padding: 30px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        .timer {
            text-align: right;
            font-size: 16px;
            font-weight: bold;
            color: #d9534f;
        }

        .question-box {
            margin-top: 20px;
            padding: 20px;
            background: #f7f7f7;
            border-radius: 8px;
            border: 1px solid #ddd;
        }

        .question-text {
            font-size: 18px;
            margin-bottom: 15px;
        }

        /* OPTIONS */
        .options-list input[type="radio"] {
            margin-right: 10px;
        }

        /* NEXT BUTTON */
        .btn-next {
            margin-top: 20px;
            padding: 12px 25px;
            background: #0066cc;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-next:hover {
            background: #004d99;
        }

        /* RIGHT PANEL */
        .right-panel {
            flex: 1;
            border-left: 1px solid #ddd;
            padding: 20px;
            background: #f9f9f9;
        }

        .right-panel h3 {
            margin-top: 0;
            text-align: center;
            color: #333;
        }

        .question-nav {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: center;
        }

        .question-btn {
            width: 40px;
            height: 40px;
            border: 1px solid #0066cc;
            border-radius: 5px;
            background: white;
            color: #0066cc;
            cursor: pointer;
            transition: 0.3s;
        }

        /* Green when answered */
        .answered {
            background: #28a745 !important;
            color: white !important;
            border-color: #1e7e34 !important;
        }
    </style>

    <script>
        var seconds = 900; // 15 minutes

        function timer() {
            var min = Math.floor(seconds / 60);
            var sec = seconds % 60;

            document.getElementById("timer").innerHTML = min + "m " + sec + "s";

            if (seconds <= 0) {
                document.getElementById("<%= btnNext.ClientID %>").click();
                return;
            }
            seconds--;
            setTimeout(timer, 1000);
        }

        window.onload = function () {
            timer();

            // Add event listener to radio buttons to change navigation color
            document.querySelectorAll("input[type=radio]").forEach(function (radio) {
                radio.addEventListener("change", function () {
                    markAnswered();
                });
            });
        };

        // Mark the right panel button when answered
        function markAnswered() {
            var answeredBtnId = document.getElementById("hfCurrentQuestion").value;

            var btn = document.getElementById("navBtn_" + answeredBtnId);
            if (btn) {
                btn.classList.add("answered");
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">

        <!-- Hidden field to store current question index -->
        <asp:HiddenField ID="hfCurrentQuestion" runat="server" />

        <div class="exam-container">

            <!-- LEFT PANEL -->
            <div class="question-panel">
                <h2>Exam</h2>
                <div class="timer">Time Remaining: <span id="timer"></span></div>

                <div class="question-box">
                    <asp:Label ID="lblQ" runat="server" CssClass="question-text"></asp:Label><br />
                    <asp:RadioButtonList ID="rbOptions" runat="server" CssClass="options-list"></asp:RadioButtonList>
                </div>

                <asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn-next" OnClick="btnNext_Click" />
            </div>

            <!-- RIGHT PANEL -->
            <div class="right-panel">
                <h3>Question Navigation</h3>

                <div class="question-nav" id="questionNav">
                    <asp:Repeater ID="rptQuestions" runat="server">
                        <ItemTemplate>
                            <asp:Button ID="navBtn" runat="server"
                                Text='<%# (Container.ItemIndex + 1).ToString() %>'
                                CssClass="question-btn"
                                CommandArgument='<%# Container.ItemIndex %>'
                                OnClick="QuestionNav_Click"
                                UseSubmitBehavior="false"
                                ClientIDMode="Static"
                                />
                            <script>
                                document.getElementById("navBtn").id = "navBtn_<%# Container.ItemIndex %>";
                            </script>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

        </div>
    </form>
</body>
</html>
