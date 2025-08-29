*** Settings ***
Resource        ../resource/resourceGeral.resource
Resource        ../resource/loginAdmin.resource
Resource        ../resource/novoUsuario.resource
Resource        ../resource/novaBoard.resource


*** Test Cases ***
CT01 - Criar diretoria (201)
    Cadastrar nova Diretoria

CT02 - Criar diretoria com letras Maiús/Minús/Acentua/& (201)
    Cadastrar nova Diretoria com letras Maiús/Minús/Acentua/&

CT03 - Criar diretoria com apenas 1 caracter no nome (BUG 201 - exp 400)
    Criar Diretoria com 1 caracter no nome

CT04 - Criar diretoria com mínimo de 2 caracteres no nome (201)
    Criar Diretoria com 2 caracteres no nome

CT05 - Criar diretoria com máximo de 50 caracteres no nome (201)
    Criar Diretoria com 50 caracteres

CT06 - Criar diretoria com mais de 50 caracteres no nome (BUG 201 - exp 400)
    Criar Diretoria com 51 caracteres no nome  


C07 - Criar diretoria em Caixa Alta e Sem Acentos (201)
    Criar Diretoria Caixa Alta e Sem Acentos 
CT08 - Não permitir duplicidade de Nome (409)
    Não permitir duplicidade de nome

CT09 - Nome da diretoria em caixa alta no Back-end (201)
    Diretoria em caixa alta no back-end

CT10 - Cadastrar nova Diretoria com campo board name vazio (200)
    Cadastrar nova Diretoria sem nome

CT11- Validar campos retornados na Listagem de Diretorias (200)
    Conferir campos na Listagem de Diretorias

CT12- Verificar Diretoria por ordem de Cadastro (200)
    Validar Ordenação por ordem de Cadastro

CT13 - Criar e Inativar Diretoria (200)
    Criar e Inativar Diretoria

CT14 - Exibir mensagem de sucesso ao editar (200)
    Exibir mensagem de sucesso ao editar

CT15 - Criar diretoria com números no nome (200)
    Números no nome

#CT16 - Deletar diretoria
    #Deletar diretoria