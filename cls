[33mcommit 364800488d605e6650595c949696923c2f27ae17[m[33m ([m[1;36mHEAD[m[33m -> [m[1;32mcomponent-control-props[m[33m, [m[1;32mcomponent-compound[m[33m)[m
Author: Madcz12 <diamondmiguel12@gmail.com>
Date:   Tue Jul 29 15:46:38 2025 -0400

    Component compound listo

[1mdiff --git a/public/coffee-mug.png b/public/coffee-mug.png[m
[1mnew file mode 100644[m
[1mindex 0000000..c19c208[m
Binary files /dev/null and b/public/coffee-mug.png differ
[1mdiff --git a/src/02-components-patterns/assets/no-image.jpg b/src/02-components-patterns/assets/no-image.jpg[m
[1mnew file mode 100644[m
[1mindex 0000000..ae122b0[m
Binary files /dev/null and b/src/02-components-patterns/assets/no-image.jpg differ
[1mdiff --git a/src/02-components-patterns/components/ProductButtons.tsx b/src/02-components-patterns/components/ProductButtons.tsx[m
[1mnew file mode 100644[m
[1mindex 0000000..62f798f[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/components/ProductButtons.tsx[m
[36m@@ -0,0 +1,20 @@[m
[32m+[m[32mimport { useContext } from "react";[m
[32m+[m[32mimport { ProductContext } from "./ProductCard";[m
[32m+[m[32mimport styles from "../styles/styles.module.css";[m
[32m+[m
[32m+[m[32mexport const ProductButtons = () => {[m
[32m+[m[41m  [m
[32m+[m[32m  const {increaseBy, counter} = useContext(ProductContext);[m
[32m+[m
[32m+[m[32m    return ([m
[32m+[m[32m      <div className={styles.buttonsContainer}>[m
[32m+[m[32m        <button onClick={() => increaseBy(-1)} className={styles.buttonMinus}>[m
[32m+[m[32m          -[m
[32m+[m[32m        </button>[m
[32m+[m[32m        <div className={styles.counterLabel}>{counter}</div>[m
[32m+[m[32m        <button onClick={() => increaseBy(+1)} className={styles.buttonAdd}>[m
[32m+[m[32m          +[m
[32m+[m[32m        </button>[m
[32m+[m[32m      </div>[m
[32m+[m[32m    );[m
[32m+[m[32m}[m
\ No newline at end of file[m
[1mdiff --git a/src/02-components-patterns/components/ProductCard.tsx b/src/02-components-patterns/components/ProductCard.tsx[m
[1mnew file mode 100644[m
[1mindex 0000000..f928c24[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/components/ProductCard.tsx[m
[36m@@ -0,0 +1,27 @@[m
[32m+[m
[32m+[m[32mimport { useProduct } from '../hooks/useProduct';[m
[32m+[m[32mimport { createContext } from 'react';[m
[32m+[m[32mimport type { ProductCardProps, ProductContextProps } from '../interfaces/interfaces';[m
[32m+[m[32mimport styles from "../styles/styles.module.css";[m
[32m+[m
[32m+[m[32mexport const ProductContext = createContext({} as ProductContextProps);[m
[32m+[m[32mconst { Provider } = ProductContext;[m
[32m+[m
[32m+[m[32mexport const ProductCard = ({ children, product }: ProductCardProps) => {[m
[32m+[m[32m  const { counter, increaseBy } = useProduct();[m
[32m+[m
[32m+[m[32m  return ([m
[32m+[m[32m    <Provider[m
[32m+[m[32m      value={{[m
[32m+[m[32m        counter,[m
[32m+[m[32m        increaseBy,[m
[32m+[m[32m        product,[m
[32m+[m[32m      }}[m
[32m+[m[32m    >[m
[32m+[m[32m      <div className={styles.productCard}>[m
[32m+[m[32m        {children}[m
[32m+[m[32m      </div>[m
[32m+[m[32m    </Provider>[m
[32m+[m[32m  );[m
[32m+[m[32m};[m
[32m+[m
[1mdiff --git a/src/02-components-patterns/components/ProductImage.tsx b/src/02-components-patterns/components/ProductImage.tsx[m
[1mnew file mode 100644[m
[1mindex 0000000..c123698[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/components/ProductImage.tsx[m
[36m@@ -0,0 +1,22 @@[m
[32m+[m[32mimport { useContext } from 'react';[m
[32m+[m[32mimport { ProductContext } from './ProductCard';[m
[32m+[m[32mimport noImage from '../assets/no-image.jpg';[m
[32m+[m[32mimport styles from "../styles/styles.module.css";[m
[32m+[m
[32m+[m[32mexport const ProductImage = ({ img = '' }) => {[m
[32m+[m[41m  [m
[32m+[m[32m  const { product } = useContext(ProductContext);[m
[32m+[m[32m  let imgToShow: string;[m
[32m+[m
[32m+[m[32m  if (img) {[m
[32m+[m[32m    imgToShow = img;[m
[32m+[m[32m  } else if (product.img) {[m
[32m+[m[32m    imgToShow = product.img[m
[32m+[m[32m  } else {[m
[32m+[m[32m    imgToShow = noImage;[m
[32m+[m[32m  }[m
[32m+[m
[32m+[m[32m    return ([m
[32m+[m[32m      <img className={styles.productImg} src={imgToShow} alt="Coffee Mug" />[m
[32m+[m[32m    );[m
[32m+[m[32m}[m
\ No newline at end of file[m
[1mdiff --git a/src/02-components-patterns/components/ProductTitle.tsx b/src/02-components-patterns/components/ProductTitle.tsx[m
[1mnew file mode 100644[m
[1mindex 0000000..a3ef72c[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/components/ProductTitle.tsx[m
[36m@@ -0,0 +1,14 @@[m
[32m+[m[32mimport { useContext } from "react";[m
[32m+[m[32mimport { ProductContext } from "./ProductCard";[m
[32m+[m[32mimport styles from "../styles/styles.module.css";[m
[32m+[m
[32m+[m[32mexport const ProductTitle = ({title}: {title?: string}) => {[m
[32m+[m
[32m+[m[32m  const { product } = useContext(ProductContext);[m
[32m+[m
[32m+[m[32m  return([m
[32m+[m[32m    <span className={styles.productDescription}>[m
[32m+[m[32m      { title ? title : product.title }[m
[32m+[m[32m    </span>[m
[32m+[m[32m  );[m
[32m+[m[32m}[m
\ No newline at end of file[m
[1mdiff --git a/src/02-components-patterns/components/index.ts b/src/02-components-patterns/components/index.ts[m
[1mnew file mode 100644[m
[1mindex 0000000..5b5e060[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/components/index.ts[m
[36m@@ -0,0 +1,18 @@[m
[32m+[m[32mimport { ProductCard as ProductCardHOC } from './ProductCard';[m
[32m+[m
[32m+[m[32mimport { ProductButtons } from './ProductButtons';[m
[32m+[m[32mimport { ProductImage } from './ProductImage';[m
[32m+[m[32mimport { ProductTitle } from './ProductTitle';[m
[32m+[m[32mimport type { ProductCardHOCProps } from '../interfaces/interfaces';[m
[32m+[m
[32m+[m[32mexport { ProductButtons } from './ProductButtons';[m
[32m+[m[32mexport { ProductImage } from './ProductImage';[m
[32m+[m[32mexport { ProductTitle } from './ProductTitle';[m
[32m+[m
[32m+[m[32mexport const ProductCard: ProductCardHOCProps = Object.assign(ProductCardHOC, {[m
[32m+[m[32m    Title: ProductTitle,[m[41m [m
[32m+[m[32m    Image: ProductImage,[m
[32m+[m[32m    Buttons: ProductButtons[m
[32m+[m[32m})[m
[32m+[m
[32m+[m[32mexport default ProductCard;[m
\ No newline at end of file[m
[1mdiff --git a/src/02-components-patterns/hooks/useProduct.ts b/src/02-components-patterns/hooks/useProduct.ts[m
[1mnew file mode 100644[m
[1mindex 0000000..9c5f23b[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/hooks/useProduct.ts[m
[36m@@ -0,0 +1,16 @@[m
[32m+[m[32mimport { useState } from "react";[m
[32m+[m
[32m+[m
[32m+[m[32mexport const useProduct = () => {[m
[32m+[m
[32m+[m[32m    const [counter, setCounter] = useState(0);[m
[32m+[m
[32m+[m[32m    const increaseBy = (value: number) => {[m
[32m+[m[32m        setCounter(prev => Math.max(prev + value, 0))[m
[32m+[m[32m    }[m
[32m+[m
[32m+[m[32m    return {[m
[32m+[m[32m        counter,[m
[32m+[m[32m        increaseBy[m
[32m+[m[32m    }[m
[32m+[m[32m}[m
[1mdiff --git a/src/02-components-patterns/interfaces/interfaces.ts b/src/02-components-patterns/interfaces/interfaces.ts[m
[1mnew file mode 100644[m
[1mindex 0000000..0cfdc46[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/interfaces/interfaces.ts[m
[36m@@ -0,0 +1,29 @@[m
[32m+[m[32mimport type { JSX, ReactElement } from 'react';[m
[32m+[m
[32m+[m[32mexport interface ProductCardProps{[m
[32m+[m[32m  product: Product;[m
[32m+[m[32m  children?: ReactElement | ReactElement[][m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mexport interface Product {[m
[32m+[m[32m    id: string;[m
[32m+[m[32m    title: string;[m
[32m+[m[32m    img?: string;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mexport interface ProductContextProps {[m
[32m+[m[32m  counter: number;[m
[32m+[m[32m  increaseBy: (value: number) => void;[m
[32m+[m[32m  product: Product;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mexport interface ProductCardHOCProps {[m
[32m+[m[32m  ({ children, product }: ProductCardProps): JSX.Element,[m
[32m+[m[32m  Title: ({ title }: {[m
[32m+[m[32m    title?: string;[m
[32m+[m[32m  }) => JSX.Element,[m
[32m+[m[32m  Image: ({ img }: {[m
[32m+[m[32m    img?: string;[m
[32m+[m[32m  }) => JSX.Element,[m
[32m+[m[32m  Buttons: () => JSX.Element[m
[32m+[m[32m}[m
\ No newline at end of file[m
[1mdiff --git a/src/02-components-patterns/pages/ShoppingPage.tsx b/src/02-components-patterns/pages/ShoppingPage.tsx[m
[1mnew file mode 100644[m
[1mindex 0000000..fbf4f2f[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/pages/ShoppingPage.tsx[m
[36m@@ -0,0 +1,39 @@[m
[32m+[m[32mimport { ProductButtons, ProductCard, ProductImage, ProductTitle } from '../components';[m
[32m+[m
[32m+[m[32mconst product = {[m
[32m+[m[32m    id: '1',[m[41m [m
[32m+[m[32m    title: 'Coffee Mug - Card',[m
[32m+[m[32m    img: './coffee-mug.png'[m
[32m+[m[32m}[m
[32m+[m
[32m+[m
[32m+[m[32mexport const ShoppingPage = () => {[m
[32m+[m[32m  return ([m
[32m+[m[32m    <div>[m
[32m+[m[32m      <h1>Shopping Page</h1>[m
[32m+[m[32m      <hr />[m
[32m+[m
[32m+[m[32m      <div[m
[32m+[m[32m        style={{[m
[32m+[m[32m          display: "flex",[m
[32m+[m[32m          flexDirection: "row",[m
[32m+[m[32m          flexWrap: "wrap",[m
[32m+[m[32m        }}[m
[32m+[m[32m      >[m
[32m+[m[32m{/*         <ProductCard product={product}>[m
[32m+[m[32m          <ProductCard.Image/>[m
[32m+[m[32m            <ProductCard.Title title={'Hola Mundo'} />[m
[32m+[m[32m          <ProductCard.Buttons />[m[41m [m
[32m+[m
[32m+[m[32m        </ProductCard> */}[m
[32m+[m
[32m+[m
[32m+[m[32m        <ProductCard product={product}>[m
[32m+[m[32m          <ProductImage />[m
[32m+[m[32m          <ProductTitle title='HolaMundo' />[m
[32m+[m[32m          <ProductButtons />[m
[32m+[m[32m        </ProductCard>[m
[32m+[m[32m      </div>[m
[32m+[m[32m    </div>[m
[32m+[m[32m  );[m
[32m+[m[32m}[m
[1mdiff --git a/src/02-components-patterns/styles/styles.module.css b/src/02-components-patterns/styles/styles.module.css[m
[1mnew file mode 100644[m
[1mindex 0000000..48ab3f8[m
[1m--- /dev/null[m
[1m+++ b/src/02-components-patterns/styles/styles.module.css[m
[36m@@ -0,0 +1,62 @@[m
[32m+[m
[32m+[m
[32m+[m[32m.productCard {[m
[32m+[m[32m    background-color: white;[m
[32m+[m[32m    border-radius: 15px;[m
[32m+[m[32m    color: black;[m
[32m+[m[32m    padding-bottom: 5px;[m
[32m+[m[32m    width: 250px;[m
[32m+[m[32m    margin-right: 5px;[m
[32m+[m[32m    margin-top: 5px;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m.productImg {[m
[32m+[m[32m    border-radius: 15px 15px 0px 0px;[m
[32m+[m[32m    width: 100%;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m.productDescription {[m
[32m+[m[32m    margin: 10px;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m.buttonsContainer {[m
[32m+[m[32m    margin: 10px;[m
[32m+[m[32m    display: flex;[m
[32m+[m[32m    flex-direction: row;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m.buttonMinus {[m
[32m+[m[32m    cursor: pointer;[m
[32m+[m[32m    background-color: transparent;[m
[32m+[m[32m    border: 1px solid black;[m
[32m+[m[32m    border-radius: 5px 0px 0px 5px;[m
[32m+[m[32m    font-size: 20px;[m
[32m+[m[32m    width: 30px;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m.buttonMinus:hover {[m
[32m+[m[32m    background-color: rgba(0, 0, 0, 0.1);[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m.countLabel {[m
[32m+[m[32m    border-bottom: 1px solid black;[m
[32m+[m[32m    border-top: 1px solid black;[m
[32m+[m[32m    font-size: 16px;[m
[32m+[m[32m    height: 25px;[m
[32m+[m[32m    padding-top: 5px;[m
[32m+[m[32m    text-align: center;[m
[32m+[m[32m    width: 30px;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m.buttonAdd {[m
[32m+[m[32m    cursor: pointer;[m
[32m+[m[32m    background-color: transparent;[m
[32m+[m[32m    border: 1px solid black;[m
[32m+[m[32m    border-radius: 0px 5px 5px 0px;[m
[32m+[m[32m    font-size: 20px;[m
[32m+[m[32m    width: 30px;[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m.buttonAdd:hover {[m
[32m+[m[32m    background-color: rgba(0, 0, 0, 0.1);[m
[32m+[m[32m}[m
\ No newline at end of file[m
[1mdiff --git a/src/routes/Navigation.tsx b/src/routes/Navigation.tsx[m
[1mindex 905d6ff..d4484ff 100644[m
[1m--- a/src/routes/Navigation.tsx[m
[1m+++ b/src/routes/Navigation.tsx[m
[36m@@ -1,55 +1,55 @@[m
[31m-import {BrowserRouter,NavLink,Routes,Route,Navigate} from "react-router-dom";[m
[31m-import { routes } from "./routes";[m
[31m-import logo from "../logo.svg";[m
[31m-import { Suspense } from "react";[m
[31m-[m
[32m+[m[32mimport {[m
[32m+[m[32m  BrowserRouter as Router,[m
[32m+[m[32m  Routes,[m
[32m+[m[32m  Route,[m
[32m+[m[32m  NavLink,[m
[32m+[m[32m} from "react-router-dom";[m
 [m
[32m+[m[32mimport logo from "../logo.svg";[m
[32m+[m[32mimport { ShoppingPage } from "../02-components-patterns/pages/ShoppingPage";[m
 [m
 export const Navigation = () => {[m
[31m-[m
[31m-[m
[31m-[m
   return ([m
[31m-    <Suspense fallback={null}>[m
[31m-      <BrowserRouter>[m
[31m-        <div className="main-layout">[m
[31m-          <nav>[m
[31m-            <img src={logo} alt="React Logo" />[m
[31m-            <ul>[m
[31m-              {[m
[31m-                routes.map(({to, name}) => ([m
[31m-                  <li key={to}>[m
[31m-                  <NavLink[m
[31m-                    to={to}[m
[31m-                    className={({ isActive }) =>[m
[31m-                      isActive ? "nav-active" : ""[m
[31m-                    }[m
[31m-                  >[m
[31m-                    {name}[m
[31m-                  </NavLink>[m
[31m-                </li>[m
[31m-                ))[m
[31m-              }[m
[31m-[m
[31m-            </ul>[m
[31m-          </nav>[m
[31m-[m
[31m-          <Routes>[m
[31m-            {[m
[31m-              routes.map(({path, Component}) => ([m
[31m-                <Route[m
[31m-                  key={path}[m
[31m-                  path={path}[m
[31m-                  element={<Component />}[m
[31m-                />[m
[31m-              ))[m
[31m-            }[m
[31m-[m
[31m-[m
[31m-            <Route path="/*" element={<Navigate to={routes[0].to} replace />} />[m
[31m-          </Routes>[m
[31m-        </div>[m
[31m-        </BrowserRouter>[m
[31m-      </Suspense>[m
[32m+[m[32m    <Router>[m
[32m+[m[32m      <div className="main-layout">[m
[32m+[m[32m        <nav>[m
[32m+[m[32m          <img src={logo} alt="React Logo" />[m
[32m+[m[32m          <ul>[m
[32m+[m[32m            <li>[m
[32m+[m[32m              <NavLink[m
[32m+[m[32m                to="/"[m
[32m+[m[32m                className={({ isActive }) => (isActive ? "nav-active" : "")}[m
[32m+[m[32m              >[m
[32m+[m[32m                Shopping[m
[32m+[m[32m              </NavLink>[m
[32m+[m[32m            </li>[m
[32m+[m[32m            <li>[m
[32m+[m[32m              <NavLink[m
[32m+[m[32m                to="/about"[m
[32m+[m[32m                className={({ isActive }) => (isActive ? "nav-active" : "")}[m
[32m+[m[32m              >[m
[32m+[m[32m                About[m
[32m+[m[32m              </NavLink>[m
[32m+[m[32m            </li>[m
[32m+[m[32m            <li>[m
[32m+[m[32m              <NavLink[m
[32m+[m[32m                to="/users"[m
[32m+[m[32m                className={({ isActive }) => (isActive ? "nav-active" : "")}[m
[32m+[m[32m              >[m
[32m+[m[32m                Users[m
[32m+[m[32m              </NavLink>[m
[32m+[m[32m            </li>[m
[32m+[m[32m          </ul>[m
[32m+[m[32m        </nav>[m
[32m+[m
[32m+[m[32m        {/* A <Switch> looks through its children <Route>s and[m
[32m+[m[32m            renders the first one that matches the current URL. */}[m
[32m+[m[32m        <Routes>[m
[32m+[m[32m          <Route path="/about" element={<h1>About</h1>} />[m
[32m+[m[32m          <Route path="/users" element={<h1>Users</h1>} />[m
[32m+[m[32m          <Route path="/" element={<ShoppingPage/>} />[m
[32m+[m[32m        </Routes>[m
[32m+[m[32m      </div>[m
[32m+[m[32m    </Router>[m
   );[m
 };[m
