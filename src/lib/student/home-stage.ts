export type HomeStage = "PE" | "ME";

/**
 * Which exam opens when a student comes to the site (founder, 31 Dec 2026): ME only for a student with ME
 * Premium whose subject is chosen. A PE student who only looked at ME keeps opening PE. `null` shows the
 * PE / ME choice. ME Premium with no subject yet and no PE goes to ME to choose it.
 */
export function homeStage(s: { mePremium: boolean; meSubjectChosen: boolean; peStarted: boolean }): HomeStage | null {
  if (s.mePremium && s.meSubjectChosen) return "ME";
  if (s.peStarted) return "PE";
  return s.mePremium ? "ME" : null;
}
