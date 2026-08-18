import re
import unicodedata
import nltk
from nltk.corpus import stopwords

# 1. Baixar o vocabulário de stopwords em português (necessário apenas na primeira execução)
nltk.download('stopwords')

# Carregar as stopwords em português ("de", "o", "para", "a", "com", etc.)
stop_words_pt = set(stopwords.words('portuguese'))

def preprocessar_texto(texto):
    if not isinstance(texto, str):
        return ""

    # Passo 1: Converter para minúsculas
    texto = texto.lower()
    
    # Passo 2: Remover acentuação
    # Normaliza a string quebrando os caracteres acentuados em caractere + acento 
    # e depois ignora (remove) os acentos (caracteres não-ASCII)
    texto = unicodedata.normalize('NFKD', texto).encode('ASCII', 'ignore').decode('utf-8')
    
    # Passo 3: Remover pontuação
    # Substitui qualquer coisa que não seja palavra (\w) ou espaço (\s) por um espaço vazio
    texto = re.sub(r'[^\w\s]', ' ', texto)
    
    # Opcional: Remover números (se números não forem relevantes para o seu modelo)
    texto = re.sub(r'\d+', ' ', texto)
    
    # Passo 4: Tokenização e remoção de stopwords
    # Divide o texto em palavras
    palavras = texto.split()
    
    # Filtra as palavras, mantendo apenas aquelas que não estão na lista de stopwords
    palavras_limpas = [palavra for palavra in palavras if palavra not in stop_words_pt]
    
    # Reconstroi o texto limpo
    texto_limpo = ' '.join(palavras_limpas)
    
    return texto_limpo

# ==========================================
# Exemplo de uso:
# ==========================================
texto_original = "O rápido cachorro marrom, pulou sobre o cão preguiçoso! Mas para onde ele foi depois de pular?"
texto_tratado = preprocessar_texto(texto_original)

print("Original:", texto_original)
print("Tratado :", texto_tratado)
# Saída esperada: "rapido cachorro marrom pulou sobre cao preguicoso onde foi pular"