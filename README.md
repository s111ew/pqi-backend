# PQI Quiz Email Service

This is the backend service for handling and sending result emails using Node.js, Express, and Nodemailer.

## Features

- Lightweight Express server
- Email sending via Nodemailer
- HTML email template for consistent styling

## File Structure

```
.gitignore
emailService.js          # Core logic for configuring and sending emails
emailTemplate.html       # HTML template for email content
index.js                 # Express server entry point
package-lock.json
package.json
test-mail.sh             # Sends a test email to check the server works
```

## Technologies Used

- Node.js
- Express
- Nodemailer

## Setup Instructions

Requires Node.js 20.19 or newer (`node -v` to check).

### 1. Clone the Repository

```bash
git clone https://github.com/s111ew/pqi-backend.git
cd pqi-backend
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Set Up Environment Variables

Create a `.env` file in the root directory with the following variables:

```env
FROM_EMAIL=your@email.com
SMTP_HOST=smtp.mailprovider.com
SMTP_USER=your@email.com
SMTP_PORT=587
SMTP_PASS=yourpassword
```

### 4. Run the Server

```bash
node index.js
```

The server will start on the configured port (default is 3000).

For development, `npm run dev` restarts the server automatically when files change.

## Testing

To check that the server runs and emails are sent:

1. Start the server: `npm run dev`
2. In a second terminal, in the project folder, run:

   ```bash
   bash test-mail.sh your@email.com
   ```

The script sends a quiz result with 20 sample answers to the given address. The output should end with `{"message":"Email sent successfully"}`, and the email should arrive with its formatting and colours intact.

If you see `Connection refused`, the server is not running. If you get `Failed to send email`, check the SMTP settings in `.env` and the server's terminal for the error.

## Customising Email

The markup for the email body sent to users lives in `emailTemplate.html`. This can easily be customised as standard HTML.

There are variables within the template, denoted with:

```
{{variableName}}
```

These can be configured within `emailService.js` with the matching variable name.

## API Endpoints

### POST /send-results

Sends an email using the provided data.

#### Request Body:

```json
{
  "firstName": "User name",
  "answers": "Array of questions with user's numerical answers",
  "email": "User email address"
}
```

#### Response:

```json
{
  "message": "Email sent successfully"
}
```
