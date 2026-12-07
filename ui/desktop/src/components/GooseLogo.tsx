import { HansaMark } from '../branding/HansaMark';
import { cn } from '../utils';

interface GooseLogoProps {
  className?: string;
  size?: 'default' | 'small';
  hover?: boolean;
}

export default function GooseLogo({
  className = '',
  size = 'default',
  hover = true,
}: GooseLogoProps) {
  const frame = size === 'small' ? 'w-8 h-8' : 'w-16 h-16';

  return (
    <div className={cn(className, frame, 'relative')}>
      <HansaMark
        className={cn(
          frame,
          'absolute left-0 bottom-0',
          hover && 'transition-transform duration-300 hover:scale-105'
        )}
      />
    </div>
  );
}
