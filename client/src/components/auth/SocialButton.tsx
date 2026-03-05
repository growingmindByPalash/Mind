import { Loader2 } from "lucide-react";

interface SocialButtonProps {
  icon: React.ReactNode;
  label: string;
  onClick: () => void;
  loading?: boolean;
}

const SocialButton = ({ icon, label, onClick, loading }: SocialButtonProps) => (
  <button
    type="button"
    onClick={onClick}
    disabled={loading}
    className="flex w-full items-center justify-center gap-3 rounded-lg border border-input bg-card px-4 py-3 text-sm font-medium text-foreground transition-all hover:bg-secondary disabled:opacity-50"
  >
    {loading ? <Loader2 size={18} className="animate-spin" /> : icon}
    {label}
  </button>
);

export default SocialButton;
