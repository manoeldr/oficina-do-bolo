import './style.css';
import type {ReactNode} from 'react';
export const metadata={title:'Oficina do Bolo',description:'Contribuições e momentos da Automação'};
export default function Layout({children}:{children:ReactNode}){return <html lang="pt-BR"><body>{children}</body></html>}
