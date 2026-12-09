import type { MetadataRoute } from 'next';
export default function manifest(): MetadataRoute.Manifest {return {name:'Oficina do Bolo',short_name:'Oficina do Bolo',start_url:'/',display:'standalone',background_color:'#fafaf9',theme_color:'#fafaf9',lang:'pt-BR',icons:[{src:'/icon.svg',sizes:'any',type:'image/svg+xml'}]};}
