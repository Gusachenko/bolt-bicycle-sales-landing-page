export interface Bike {
  id: string;
  name: string;
  category: string;
  price: number;
  original_price: number | null;
  image_url: string;
  description: string;
  rating: number;
  review_count: number;
  badge: string | null;
  in_stock: boolean;
  created_at: string;
}

export type BikeCategory = 'All' | 'Mountain' | 'Road' | 'Electric' | 'Urban' | 'Kids';
