export const GK_TOPICS = [
  ["history", "History"], ["government", "Government"], ["geography", "Geography"], ["world_affairs", "World affairs"], ["science", "Science"],
] as const;
export type GkTopic = (typeof GK_TOPICS)[number][0];
export const GK_TOPIC_LABELS: Record<string, string> = Object.fromEntries(GK_TOPICS);
export type GkNote = { id: string; scope: "Bhutan" | "World"; topic: GkTopic; fact: string; explanation: string; source_title: string | null; source_url: string | null };
