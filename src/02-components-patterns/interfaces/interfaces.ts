import type { JSX } from 'react';
import type { Props as ProductButtonProps } from '../components/ProductButtons';
import type { Props as ProductCardProps } from '../components/ProductCard';
import type { Props as ProductImageProps } from '../components/ProductImage';
import type { Props as ProductTitleProps } from '../components/ProductTitle';

export interface Product {
    id:     string;
    img?:   string;
    title:  string;
}

export interface ProductContextProps {
  counter: number;
  increaseBy: (value: number) => void;
  product: Product;
}

export interface ProductCardHOCProps {
  ({ children, product }: ProductCardProps): JSX.Element,
  Buttons: (Props: ProductButtonProps) => JSX.Element
  Image: (Props: ProductImageProps) => JSX.Element,
  Title: (Props: ProductTitleProps) => JSX.Element,
}

export interface onChangeArgs {
  product: Product;
  count: number; 
}

export interface ProductInCart extends Product {
  count: number
}