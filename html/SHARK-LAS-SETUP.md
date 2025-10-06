# 🦈 Configuración Específica para shark-las.com

## 📋 Plan de Despliegue:

### **PASO 1: Configurar DNS** ⚠️ **¡HAZLO PRIMERO!**
En tu proveedor de dominio (donde compraste shark-las.com), configura:
- **Registro A:** `@` → `74.208.167.195`
- **Registro A:** `www` → `74.208.167.195`

### **PASO 2: Esperar Propagación DNS (15-30 minutos)**
Verifica que funcione:
```bash
nslookup shark-las.com
nslookup www.shark-las.com
```
Ambos deben mostrar: `74.208.167.195`

### **PASO 3: Desplegar en VPS**
```bash
# Opción A: Script automático (Windows)
deploy.bat

# Opción B: Manual
ssh root@74.208.167.195
cd /root/sharklas
docker-compose up -d --build
```

### **PASO 4: Verificar que funciona**
- ✅ **http://74.208.167.195** (debe funcionar inmediatamente)
- ✅ **http://shark-las.com** (después de DNS)

### **PASO 5: Activar SSL (Opcional pero recomendado)**
```bash
ssh root@74.208.167.195
cd /root/sharklas
docker-compose -f docker-compose.ssl.yml up -d
```

## 🤔 **¿Por qué primero la IP?**

1. **74.208.167.195** = Acceso directo al servidor (siempre funciona)
2. **shark-las.com** = Requiere configuración DNS (toma tiempo)

Es como tener la dirección exacta de una casa (IP) vs. el nombre de la calle (dominio).

## 🎯 **Resultado Final:**

Después de todo configurado:
- **http://shark-las.com** → Tu sitio Sharklas
- **https://shark-las.com** → Con SSL (más seguro)

## 🚨 **IMPORTANTE:**

1. **Primero configura el DNS** en tu proveedor de dominio
2. **Espera la propagación** (15-30 minutos)
3. **Luego despliega** el sitio
4. **Verifica con la IP** que todo funcione
5. **Finalmente activa SSL** cuando el dominio funcione

---

**El orden es crucial: DNS → Despliegue → Verificación → SSL**