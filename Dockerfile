# Usa Node.js 20 (Versão Alpine leve)
FROM node:20-alpine

# Define diretório de trabalho
WORKDIR /app

# Instala Git
RUN apk add --no-cache git

# 1. Clona o repositório oficial
RUN git clone https://github.com/anuraghazra/github-readme-stats.git .

# 2. Copia o seu .env
COPY .env .

# 3. Instala dependências
RUN npm install
RUN npm install express

# 4. Cria o servidor server.js com DUAS rotas agora
# Adicionamos 'import topLangs' e 'app.get(/api/top-langs)'
RUN echo "import express from 'express'; \
import stats from './api/index.js'; \
import topLangs from './api/top-langs.js'; \
const app = express(); \
app.get('/api', stats); \
app.get('/api/top-langs', topLangs); \
const port = process.env.PORT || 8080; \
app.listen(port, () => console.log('Server running on port ' + port));" > server.js

# Expõe a porta
EXPOSE 8080

# 5. Inicia usando as variáveis de ambiente
CMD ["node", "--env-file=.env", "server.js"]