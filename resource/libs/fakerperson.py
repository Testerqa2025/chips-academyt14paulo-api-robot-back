# Gerador de dados cadastrais
# Gerar Nomes, Emails e CPFs
from robot.api.deco import keyword, library
import re
import unicodedata
from faker import Faker


@library
class FakerPerson:

    def __init__(self):
        self.fake = Faker('pt_BR')

    def remover_acentos(self, txt):
        return ''.join(
            c for c in unicodedata.normalize('NFD', txt)
            if unicodedata.category(c) != 'Mn'
        )
    
    @keyword("Gerar Dados do Usuário")
    def gerar_dados_do_usuario(self):
        nome = self.fake.name()
        nome_sem_acentos = self.remover_acentos(nome.lower())
        email = nome_sem_acentos.replace(" ", ".") + "@teste.com"
        cpf = self.fake.cpf().replace(".", "").replace("-", "")
        return {
            "nome": nome,
            "email": email,
            "cpf": cpf
        }

       
