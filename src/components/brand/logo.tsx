import Image from "next/image";
import Link from "next/link";
import { siteConfig } from "@/config/site";
import { cn } from "@/lib/utils";

/** Merit Guide's logo (the whole square image, never cropped) with the name beside it. */
export function Logo({ className, href = "/" }: { className?: string; href?: string }) {
  const { logo } = siteConfig;
  return (
    <Link href={href} className={cn("inline-flex items-center gap-2.5", className)} aria-label={`${siteConfig.name} — home`}>
      {logo.src ? (
        <Image src={logo.src} alt="" width={logo.width} height={logo.height} priority className="size-12 shrink-0" />
      ) : null}
      <span className="whitespace-nowrap font-serif text-[1.3rem] font-semibold tracking-tight text-ink">
        <span className="bg-gradient-to-b from-[#f88c10] to-[#f06804] bg-clip-text text-transparent">Merit</span> <span className="text-[#ac0428]">Guide</span>
      </span>
    </Link>
  );
}

/** The founder's full "Merit Guide" banner (logo and name), shown on a white card because the artwork has a white background. */
export function Wordmark({ className }: { className?: string }) {
  const { wordmark } = siteConfig;
  return (
    <div className={cn("overflow-hidden rounded-xl keep-white bg-white px-3 py-2 shadow-sm ring-1 ring-border", className)}>
      <Image src={wordmark.src} alt={wordmark.alt} width={wordmark.width} height={wordmark.height} className="h-auto w-full" />
    </div>
  );
}
