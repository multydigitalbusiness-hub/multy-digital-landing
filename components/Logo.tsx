import React from 'react';

export const Logo: React.FC = () => {
  return (
    <div className="flex flex-col items-center justify-center select-none pt-1">
      {/* Diamonds Row - Removed negative margin for overlap, added gap for separation */}
      <div className="flex items-center justify-center mb-1 gap-1">
        {/* Blue Diamond */}
        <div className="w-[18px] h-[18px] bg-[#4285F4] rotate-45 rounded-[2px] z-10 opacity-90"></div>
        {/* Red Diamond */}
        <div className="w-[18px] h-[18px] bg-[#EA4335] rotate-45 rounded-[2px] z-20 opacity-90"></div>
        {/* Yellow Diamond */}
        <div className="w-[18px] h-[18px] bg-[#FBBC05] rotate-45 rounded-[2px] z-30 opacity-90"></div>
        {/* Green Diamond */}
        <div className="w-[18px] h-[18px] bg-[#34A853] rotate-45 rounded-[2px] z-40 opacity-90"></div>
      </div>
      
      {/* Text Section */}
      <div className="relative flex flex-col items-center -mt-1">
        {/* Multy Text */}
        <h1 className="text-[2.6rem] font-black italic text-[#003366] tracking-tighter leading-none relative z-10" 
            style={{ fontFamily: 'Inter, sans-serif', transform: 'scaleX(1.02)' }}>
          Multy
        </h1>
        
        {/* Swoosh SVG Removed */}
        
        {/* Digital Text */}
        <span className="block text-[0.7rem] font-bold text-[#EA4335] tracking-[0.4em] uppercase mt-1 relative z-10 pl-1">
          DIGITAL
        </span>
      </div>
    </div>
  );
};
