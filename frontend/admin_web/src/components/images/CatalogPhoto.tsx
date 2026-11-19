import { useState } from 'react';
import { ImageOff } from 'lucide-react';

interface CatalogPhotoProps {
  src?: string;
  alt: string;
  className: string;
}

export function CatalogPhoto({ src, alt, className }: CatalogPhotoProps) {
  const [failedSrc, setFailedSrc] = useState<string>();

  if (!src || src === failedSrc) {
    return (
      <div className={className + ' grid place-items-center bg-slate-100 text-slate-400'}
        role="img" aria-label={'Sin foto de ' + alt}>
        <ImageOff className="h-1/2 max-h-8 w-1/2 max-w-8" aria-hidden="true" />
      </div>
    );
  }

  return <img src={src} alt={alt} className={className} onError={() => setFailedSrc(src)} />;
}
