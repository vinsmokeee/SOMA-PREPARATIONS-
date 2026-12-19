// Kept out of the client editor file: server pages call it, and a "use client" file cannot be called from the server.
import type { EditorQuestion } from "@/components/admin/question-editor";

export function emptyQuestion(stage: "PE" | "ME" = "PE"): EditorQuestion {
  return {
    id: null,
    stage,
    question_type: stage === "PE" ? "mcq" : "essay",
    stem: "",
    explanation: "",
    model_answer: "",
    word_limit: "",
    subject_id: "",
    topic_id: "",
    paper_id: "",
    category_id: "",
    specialisation_id: "",
    subject_group_id: "",
    source_year: "",
    source_page: "",
    difficulty: "standard",
    marks: "1",
    estimated_seconds: "",
    is_free_sample: false,
    options: [
      { id: null, body: "", is_correct: true },
      { id: null, body: "", is_correct: false },
      { id: null, body: "", is_correct: false },
      { id: null, body: "", is_correct: false },
    ],
    rubric: [],
    references: [],
    key_points: [],
    alternative_answers: "",
  };
}
