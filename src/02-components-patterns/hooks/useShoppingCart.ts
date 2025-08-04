import { useState } from "react"
import type { Product } from "../interfaces/interfaces"

export interface ProductInCart extends Product {
    count: number
}

export const useShoppingCart = () => {

    const [shoppingCart, setShoppingCart] = useState<{ [key: string]: ProductInCart }>({});
    
    const onProductCountChange = ({ count, product }: { count: number, product: Product }) => {
        
        setShoppingCart(oldShoppingCart => {

          // valor maximo entre el count del prodcut y el count argumento
          
    
          if (count === 0) {
            // eslint-disable-next-line @typescript-eslint/no-unused-vars
            const { [product.id]: toDelete, ...rest } = oldShoppingCart;
            return rest
          }
    
          return {
            ...oldShoppingCart,
            [product.id] : {...product, count}
         } 
       })
      }

    return {
        shoppingCart, 
        onProductCountChange
    }
}
