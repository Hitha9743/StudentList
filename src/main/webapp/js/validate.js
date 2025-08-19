      function validateForm() {
          let name = document.forms[0]["name"].value.trim();
          let email = document.forms[0]["email"].value.trim();
          let valid = true;

          // Reset styles
          resetStyles();

          // Name validation
          if (name === "") {
              setError("nameError", document.forms[0]["name"], "Name is required!");
              valid = false;
          } else if (!/^[A-Za-z\s]+$/.test(name)) {
              setError("nameError", document.forms[0]["name"], "Only letters and spaces allowed!");
              valid = false;
          } else {
              setValid(document.forms[0]["name"]);
          }

          // Email validation
          if (email === "") {
              setError("emailError", document.forms[0]["email"], "Email is required!");
              valid = false;
          } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
              setError("emailError", document.forms[0]["email"], "Enter a valid email!");
              valid = false;
          } else {
              setValid(document.forms[0]["email"]);
          }

          return valid;
      }

      function setError(errorId, input, message) {
          document.getElementById(errorId).textContent = message;
          input.classList.add("error-input");
          input.classList.remove("valid-input");
      }

      function setValid(input) {
          input.classList.add("valid-input");
          input.classList.remove("error-input");
      }

      function clearError(input) {
          let errorId = input.name + "Error";
          document.getElementById(errorId).textContent = "";
          input.classList.remove("error-input");
          input.classList.remove("valid-input");
      }

      function resetStyles() {
          let inputs = document.querySelectorAll("input");
          inputs.forEach(input => {
              input.classList.remove("error-input", "valid-input");
          });
      }

      function clearAllErrors() {
          // Clear all error messages
          let errorSpans = document.querySelectorAll(".error");
          errorSpans.forEach(span => span.textContent = "");

          // Reset input borders
          resetStyles();
      }