import imaplib
import email
import getpass
import os
from datetime import datetime
import xml.etree.ElementTree as ET
import pandas as pd

def acessar_email():
    email_usuario = input("Digite seu e-mail: ")
    senha = getpass.getpass("Digite sua senha: ")
    
    try:
        mail = imaplib.IMAP4_SSL('imap.gmail.com')
        mail.login(email_usuario, senha)
        print("Login bem-sucedido!")
        return mail
    except imaplib.IMAP4.error as e:
        print("Erro ao fazer login:", e)
        return None

def baixar_anexos(mail, remetente, data_inicial, data_final, pasta_destino):
    mail.select('inbox')
    data_inicial = datetime.strptime(data_inicial, "%Y-%m-%d").strftime("%d-%b-%Y")
    data_final = datetime.strptime(data_final, "%Y-%m-%d").strftime("%d-%b-%Y")
    
    status, mensagens = mail.search(None, f'(FROM "{remetente}" SINCE "{data_inicial}" BEFORE "{data_final}")')
    
    if status != 'OK':
        print("Erro ao buscar e-mails.")
        return
    
    print(f"Encontrado(s) {len(mensagens[0].split())} e-mail(s).")
    
    if not os.path.exists(pasta_destino):
        os.makedirs(pasta_destino)
    
    for num in mensagens[0].split():
        status, data = mail.fetch(num, '(RFC822)')
        if status != 'OK':
            print("Erro ao buscar e-mail.")
            continue

        email_msg = email.message_from_bytes(data[0][1])
        for part in email_msg.walk():
            if part.get_content_maintype() == 'multipart':
                continue
            if part.get('Content-Disposition') is None:
                continue
            file_name = part.get_filename()
            if file_name:
                file_path = os.path.join(pasta_destino, file_name)
                if not os.path.isfile(file_path):
                    with open(file_path, 'wb') as f:
                        f.write(part.get_payload(decode=True))
                    print(f"Anexo {file_name} baixado para {file_path}")

def extrair_dados_xml(file_path):
    tree = ET.parse(file_path)
    root = tree.getroot()

    # Defina o namespace utilizado no XML
    namespaces = {'ns': 'http://www.portalfiscal.inf.br/cte'}

    # Extraindo os dados do XML
    try:
        ide = root.find('.//ns:infCte/ns:ide', namespaces)
        emit = root.find('.//ns:emit', namespaces)
        rem = root.find('.//ns:rem', namespaces)
        vPrest = root.find('.//ns:vPrest', namespaces)
        infCarga = root.find('.//ns:infCTeNorm/ns:infCarga', namespaces)

        nota_fiscal = ide.find('ns:nCT', namespaces).text
        data_emissao = ide.find('ns:dhEmi', namespaces).text
        cnpj_cliente = rem.find('ns:CNPJ', namespaces).text
        valor_frete = vPrest.find('ns:vTPrest', namespaces).text
        carga = infCarga.find('ns:vCarga', namespaces).text if infCarga is not None else 'N/A'

        # Comparação do CNPJ para determinar o nome
        if cnpj_cliente == '03774688008997':
            cnpj_cliente = 'Senai'
        elif cnpj_cliente == '03777341052808':
            cnpj_cliente = 'Sesi'
        else:
            cnpj_cliente = 'Desconhecido'

        return nota_fiscal, data_emissao, cnpj_cliente, valor_frete, carga
    except AttributeError as e:
        print(f"Erro ao extrair dados: {e}")
        return None

def criar_excel(dados, caminho_arquivo):
    colunas = [
        "Data de Processamento",
        "Data de Emissão",
        "Nota Fiscal",
        "Tipo",
        "CNPJ do Cliente",
        "Valor do Frete",
        "Responsável",
        "Endereço",
        "Categoria",
        "Carga"
    ]
    # Criar um DataFrame do pandas com os dados
    df = pd.DataFrame(dados, columns=colunas)
    
    # Ordenar o DataFrame por Data de Emissão e por CNPJ do Cliente (Senai primeiro, depois Sesi)
    df['Data de Emissão'] = pd.to_datetime(df['Data de Emissão'], format='%Y-%m-%dT%H:%M:%S%z')
    df = df.sort_values(by=['CNPJ do Cliente', 'Data de Emissão'], ascending=[True, True])
    
    # Formatando a Data de Emissão
    df['Data de Emissão'] = df['Data de Emissão'].dt.strftime("%d/%m/%Y")
    
    # Salvar o DataFrame em um arquivo Excel
    df.to_excel(caminho_arquivo, index=False, engine='openpyxl')
    
    print(f"Arquivo Excel salvo em {caminho_arquivo}")

def processar_arquivos(pasta, caminho_arquivo_excel):
    """
    Processa arquivos XML na pasta especificada e cria um arquivo Excel com os dados extraídos.
    
    :param pasta: Caminho para a pasta contendo os arquivos XML.
    :param caminho_arquivo_excel: Caminho completo para o arquivo Excel a ser criado.
    """
    dados = []
    
    # Iterar sobre os arquivos na pasta
    for arquivo in os.listdir(pasta):
        file_path = os.path.join(pasta, arquivo)
        
        # Processar apenas arquivos XML
        if arquivo.endswith('.xml'):
            resultado = extrair_dados_xml(file_path)
            if resultado:
                nota_fiscal, data_emissao, cnpj_cliente, valor_frete, carga = resultado
                dados.append([
                    datetime.now().strftime("%d/%m/%Y"),
                    data_emissao,
                    nota_fiscal,
                    'Multi',
                    cnpj_cliente,
                    valor_frete,
                    'Responsável',
                    'Casa',
                    'Transporte',
                    carga
                ])
    
    if dados:
        criar_excel(dados, caminho_arquivo_excel)

mail = acessar_email()
if mail:
    baixar_anexos(mail, "noreply@brudam.com.br", "2024-07-01", "2024-07-25", "anexos")

# Nome do arquivo Excel com a data de geração
data_geracao = datetime.now().strftime("Fretes %d.%m.%y")
caminho_arquivo_excel = f'{data_geracao}.xlsx'

processar_arquivos('anexos', caminho_arquivo_excel)
