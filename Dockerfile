# 1. Usar a imagem base do Node.js recomendada
FROM node:18-alpine

# 2. Definir o diretório de trabalho
WORKDIR /app

# 3. Copiar os arquivos de manifesto do projeto para aproveitar o cache do Docker
COPY package*.json ./

# 4. Instalar as dependências do React
RUN npm install

# 5. Copiar o resto do código do frontend
COPY . .

# 6. Expor a porta padrão do servidor de desenvolvimento do React
EXPOSE 3000

# 7. Comando para iniciar o servidor
CMD ["npm", "start"]