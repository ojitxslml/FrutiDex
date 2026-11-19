import { useEffect, useId, useRef, useState } from 'react';
import { Image as ImageIcon } from 'lucide-react';
import { mediaApi } from '../../api/client';

type ImageSource = { mode: 'keep' } | { mode: 'file'; file?: File } | { mode: 'url'; url: string };
const keepImage: ImageSource = { mode: 'keep' };

function httpsUrl(input: string) {
  try {
    const url = new URL(input.trim());
    return url.protocol === 'https:' && url.href.length <= 500 ? url.href : undefined;
  } catch {
    return undefined;
  }
}

// Codex (OpenAI) helped validate and preview files and URLs.
export function useImageSelection() {
  const [source, setSource] = useState<ImageSource>(keepImage);
  const uploaded = useRef<{ file: File; url: string } | null>(null);

  const reset = () => {
    uploaded.current = null;
    setSource(keepImage);
  };

  const resolve = async (kind: 'species' | 'variety') => {
    if (source.mode === 'keep') return undefined;
    if (source.mode === 'url') {
      const url = httpsUrl(source.url);
      if (!url) throw new Error('Ingresa una URL HTTPS de imagen válida.');
      return url;
    }

    const file = source.file;
    if (!file) throw new Error('Selecciona un archivo de imagen.');
    if (file.size > 10 * 1024 * 1024) throw new Error('La imagen debe pesar 10 MB o menos.');
    if (uploaded.current?.file === file) return uploaded.current.url;

    const url = await (kind === 'species' ? mediaApi.uploadSpecies(file) : mediaApi.uploadVariety(file));
    uploaded.current = { file, url };
    return url;
  };

  return { source, setSource, reset, resolve };
}

interface ImagePickerProps {
  source: ImageSource;
  onChange: (source: ImageSource) => void;
  currentUrl?: string;
  disabled?: boolean;
}

export function ImagePicker({ source, onChange, currentUrl, disabled }: ImagePickerProps) {
  const name = useId();
  const file = source.mode === 'file' ? source.file : undefined;
  const [filePreview, setFilePreview] = useState('');
  const [failedUrl, setFailedUrl] = useState<string>();
  useEffect(() => {
    if (!file) {
      setFilePreview('');
      return;
    }
    const url = URL.createObjectURL(file);
    setFilePreview(url);
    return () => URL.revokeObjectURL(url);
  }, [file]);

  const preview = source.mode === 'file' ? filePreview
    : source.mode === 'url' ? httpsUrl(source.url) : currentUrl;

  return (
    <fieldset disabled={disabled} className="space-y-3">
      <legend className="mb-2 text-sm font-bold text-slate-800">Fotografía</legend>
      <div className="flex flex-wrap gap-x-4 gap-y-2 text-xs font-semibold text-slate-700">
        <label className="flex items-center gap-1.5">
          <input type="radio" name={name} checked={source.mode === 'keep'} onChange={() => onChange(keepImage)} />
          {currentUrl ? 'Conservar actual' : 'Sin cambios'}
        </label>
        <label className="flex items-center gap-1.5">
          <input type="radio" name={name} checked={source.mode === 'file'} onChange={() => onChange({ mode: 'file' })} />
          Subir archivo
        </label>
        <label className="flex items-center gap-1.5">
          <input type="radio" name={name} checked={source.mode === 'url'} onChange={() => onChange({ mode: 'url', url: '' })} />
          Usar URL
        </label>
      </div>
      {source.mode === 'file' && (
        <input aria-label="Archivo de imagen" type="file" accept=".jpg,.jpeg,.png,.webp,.gif"
          onChange={event => onChange({ mode: 'file', file: event.target.files?.[0] })}
          className="w-full rounded-lg border border-slate-300 p-2 text-xs" />
      )}
      {source.mode === 'url' && (
        <input aria-label="URL HTTPS de la imagen" type="url" value={source.url}
          onChange={event => onChange({ mode: 'url', url: event.target.value })}
          placeholder="https://…" className="w-full rounded-lg border border-slate-300 p-2.5 text-xs" />
      )}
      <div className="flex h-36 items-center justify-center overflow-hidden rounded-xl border border-slate-200 bg-slate-100">
        {preview && failedUrl !== preview ? (
          <img key={preview} src={preview} alt="Vista previa de la fotografía" className="h-full w-full object-contain"
            onError={() => setFailedUrl(preview)} />
        ) : (
          <span className="flex items-center gap-2 text-xs text-slate-500">
            <ImageIcon className="h-4 w-4" />
            {preview ? 'No se pudo abrir la imagen' : 'Sin imagen para mostrar'}
          </span>
        )}
      </div>
    </fieldset>
  );
}
