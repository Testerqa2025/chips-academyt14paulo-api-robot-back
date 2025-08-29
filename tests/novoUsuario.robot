*** Settings ***
Resource        ../resource/resourceGeral.resource
Resource        ../resource/loginAdmin.resource
Resource        ../resource/novoUsuario.resource


*** Test Cases ***
CT01 - Criar novo usuário (201)
    Novo usuário

CT02 - Criar usuário com campo nome em branco (400)
    Cadastrar novo usuário sem nome

CT 03 - Cadastrar novo usuário com nome maior que 100 caracteres (400)
    Cadastrar novo usuário com nome maior que 100 caracteres

CT 04 - Cadastrar novo usuário com números no nome (400)
    Cadastrar novo usuário com números no nome

CT 05 - Cadastrar novo usuário sem sobrenome (400)
    Cadastrar novo usuário sem sobrenome

CT 06 - Cadastrar novo usuário com campo email em branco (400)
    Cadastrar novo usuário sem email

CT 07 - Cadastrar novo usuário com domínio de email inválido (400)
    Cadastrar novo usuário com domínio de email inválido

CT 08 - Cadastrar novo usuário com espaço no email (400)
    Cadastrar novo usuário com espaço no email

CT 09 - Campo senha em branco (400)
    Senha obrigatória

CT 10 - Senha com 7 caracteres (400)
    Senha com 7 caracteres

CT 11 - Senha com 13 caracteres (400)
    Senha com 13 caracteres

CT 12 - Nome sem letras maiúsculas (400)
    Nome sem letras maiúsculas

CT 13 - Nome sem letras minúsculas (BUG - 400)
    Nome sem letras minúsculas

CT 14 - Senha sem caracteres especiais (400)
    Senha sem caracteres especiais

CT 15 - Senha sem números (400)
    Senha sem números

CT 16 - Falta de confirmação de senha (400)
    Falta de confirmação de senha

CT 17 - Senhas diferentes (400)
    Senhas diferentes

CT 18 - Sem CPF (400)
    Sem CPF

CT 19 - Email existente (409)
    Email existente

CT 20 - Sem token (403)
    Sem token 

CT 21 - CPF existente (409)
    CPF existente