# lab06-token-swap
# Лабораторная работа №06  
## Тема: Обмен токена (PancakeSwap, BSC Testnet)

## Цель
Научиться проводить листинг токена, создавать ликвидность и выполнять обмен через PancakeSwap.

---

# 🚀 Описание проекта

В ходе лабораторной работы был создан собственный токен стандарта ERC-20, развернутый в сети **BSC Testnet**, после чего выполнены:

- Подключение MetaMask к PancakeSwap Testnet  
- Создание пула ликвидности токена в паре с tBNB  
- Покупка токена (Swap tBNB → MTK)  
- Продажа токена (Swap MTK → tBNB)  
- Верификация смарт-контракта  
- Подготовка отчёта  

---

# 📄 Смарт-контракт токена

Название | Значение
--------|---------
**Token Name** | MyToken  
**Symbol** | MTK  
**Total Supply** | 1,000,000 MTK  
**Стандарт** | ERC-20  

**Адрес контракта:**  
`0xd311d22aDd1bdFa3A0b68c6ddadF3F260157c201`

**Страница контракта на BscScan:**  
https://testnet.bscscan.com/address/0xd311d22add1bdfa3a0b68c6ddadf3f260157c201

---

# 🧪 Ход выполнения работы

### 1. Создание токена
- Контракт написан и скомпилирован в Remix  
- Выполнен деплой в BSC Testnet  
- Выпущено 1,000,000 MTK  

### 2. Подключение MetaMask к PancakeSwap  
Сеть: BSC Testnet  
URL: https://pancakeswap.finance/?chain=bscTestnet  

### 3. Добавление токена в MetaMask  
Адрес токена добавлен вручную.

### 4. Создание пула ликвидности  
Пара: **MTK / tBNB**  
Выполнено: Approve + Add Liquidity  

### 5. SWAP — покупка токена  
Транзакция Swap tBNB → MTK  
**Ссылка:**  
https://testnet.bscscan.com/tx/0x985fd723f926f22ea91e0bf4e8ef89ed5ca2a467b3ae42232912c06165888cf7

### 6. SWAP — продажа токена  
Транзакция Swap MTK → tBNB  
**Ссылка:**  
https://testnet.bscscan.com/tx/0xb1985949948265c9e84e54fb87a05d0c51db3067eeda7c54289af7d3332ad10b

---



