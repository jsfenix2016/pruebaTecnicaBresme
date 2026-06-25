import json
import os
import urllib.parse

def generate_placeholder_url(brand, description):
    """
    Genera una URL de placeholder personalizada usando placehold.co
    """
    # Usamos un guion o espacio en lugar de \n para evitar problemas de decodificación
    text = f"{brand} - {description[:25]}" 
    encoded_text = urllib.parse.quote_plus(text)
    
    bg_color = "2c3e50" 
    text_color = "ffffff" 
    
    return f"https://placehold.co/400x400/{bg_color}/{text_color}.png?text={encoded_text}"
    
def main():
    json_path = '../assets/mocks/products.json'
    
    if not os.path.exists(json_path):
        print(f"❌ No se encontró el archivo en: {json_path}")
        return

    print("📂 Cargando productos desde products.json...")
    with open(json_path, 'r', encoding='utf-8') as f:
        products = json.load(f)

    print(f"🚀 Generando imágenes personalizadas para {len(products)} productos...")
    
    for i, product in enumerate(products):
        brand = product.get('Marca', 'Bresme')
        description = product.get('Descripción', 'Producto')
        
        # Generamos la URL dinámica
        image_url = generate_placeholder_url(brand, description)
        product['imageUrl'] = image_url
        
        print(f"[{i+1}/{len(products)}] ✅ Generada para: {description[:40]}")

    output_path = '../assets/mocks/products_with_images.json'
    with open(output_path, 'w', encoding='utf-8') as f:
        json.dump(products, f, indent=4, ensure_ascii=False)

    print(f"\n🎉 ¡Proceso completado!")
    print(f"💾 Archivo guardado en: {output_path}")
    print(f"👉 Ahora solo tienes que reemplazar tu JSON original o actualizar la ruta en tu código.")

if __name__ == "__main__":
    main()