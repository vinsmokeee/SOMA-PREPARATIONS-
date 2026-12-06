import { z } from "zod";

export const aiFundsSchema = z
  .object({
    kind: z.enum(["added", "balance"]),
    amount_usd: z.coerce.number().min(0).max(1_000_000),
    note: z.string().trim().max(300).optional(),
  })
  .refine((v) => v.kind === "balance" || v.amount_usd > 0, { message: "Enter an amount above zero.", path: ["amount_usd"] });
