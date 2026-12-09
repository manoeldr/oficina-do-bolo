import './style.css';
import type {ReactNode} from 'react';
export const metadata={title:'Oficina do Bolo',description:'Contribuições e momentos da Automação'};
export default function Layout({children}:{children:ReactNode}){return <html lang="pt-BR"><body>{children}</body></html>}
export const viewport={width:'device-width',initialScale:1,viewportFit:'cover' as const};
