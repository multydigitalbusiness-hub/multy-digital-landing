import React from 'react';

export interface ServiceItem {
  id: string;
  title: string;
  subtitle: string;
  icon: React.ReactNode;
  whatsappMessage?: string;
}

export interface NavLink {
  label: string;
  href: string;
}
