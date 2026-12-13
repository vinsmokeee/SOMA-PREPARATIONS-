import type { Metadata } from "next";
import { LegalPage } from "@/components/site/legal-page";

export const metadata: Metadata = { title: "Privacy" };

export default function PrivacyPage() {
  return (
    <LegalPage title="Privacy" updated="13 December 2026">
      <p>This notice explains what personal information Merit Guide collects and how it is used.</p>
      <h2>What we collect</h2>
      <ul>
        <li>Account details: your name, Citizen ID number, email address and, optionally, phone number and dzongkhag. The Citizen ID is used only to identify you when you ask us for support; it is seen only by authorised staff.</li>
        <li>Learning data: your examination attempts, answers, scores and progress.</li>
        <li>Payment records: order references and payment verification details. We never store banking passwords or PINs.</li>
        <li>Messages you send us through the contact form.</li>
      </ul>
      <h2>How we use it</h2>
      <ul>
        <li>To provide your account, examinations, results and analytics.</li>
        <li>To verify payments and grant access to packages.</li>
        <li>To respond to support requests and improve Merit Guide.</li>
      </ul>
      <h2>Who can see it</h2>
      <p>Your learning data is visible to you and to authorised Merit Guide staff who need it to operate the service (for example, an evaluator marking a written answer you submitted). We do not sell personal information.</p>
      <h2>AI marking and our service providers</h2>
      <p>When you submit a written answer, its text (or a reading of your handwritten page) is sent to an artificial-intelligence service, Anthropic, so that it can suggest marks and feedback. Merit Guide stores your data with our database provider, Supabase, on servers in Tokyo, Japan, outside Bhutan. We use these providers only to run Merit Guide and do not sell your information.</p>
      <h2>Payments and subscriptions</h2>
      <p>For purchases we keep your orders, the amount paid, transaction references, any payment screenshot you upload and subscription history. Screenshots are stored privately and seen only by staff who verify payments. Card or bank-login details are handled by the bank or payment provider, never stored by Merit Guide.</p>
      <h2>Account security</h2>
      <p>To protect your account and enforce the <a href="/account-policy">account-sharing policy</a>, we record the devices you use (browser and system type, a random device identifier), approximate country from your internet connection, and sign-in times. We do not use GPS location.</p>
      <h2>Error reports</h2>
      <p>If something breaks, Merit Guide can send a short error report to Sentry, a service we use to find and fix bugs. A report holds the page address (without anything after it), the error message with personal details removed, and your browser and device type. We set it up so it does not include your name, email, Citizen ID, account, cookies, answers or IP address, and we do not use screen recordings.</p>
      <h2>Notifications</h2>
      <p>We send account, payment, subscription and security messages inside Merit Guide, and by e-mail where e-mail sending is set up.</p>
      <h2>How long we keep it</h2>
      <p>We keep your account and learning data while you prepare for the examination year. We delete personal data and learning history 10 days after that year&apos;s examination. If you ask us to delete your account, we delete it at the same time. We keep payment and accounting records, including the name and e-mail address linked to each payment and the number of students, for as long as tax and accounting rules require.</p>
      <h2>Your choices</h2>
      <p>You can update your profile at any time and ask us to delete your account through the contact page.</p>
    </LegalPage>
  );
}
