*** Settings ***
Documentation    Criação de Novo Usuário
Resource         ../resource/resourceGeral.resource
Resource         ../resource/loginAdmin.resource
Library          RequestsLibrary
Library          Collections
Library          String
Library          OperatingSystem

# 1°- Tipo de teste: Funcional -> Caminho feliz (happy path)
*** Keywords ***
Novo usuário
    ${token}                       Pegar Token Admin        # <- Entrar com Token admin válido
    Gerar Dados do Usuário Fake                             # <- Gerar dados faker person para o novo usuário
    ${body}                        Create Dictionary        # <- Cadastrar dados do novo usuário
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json         Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user        json=${body}    headers=${headers}    expected_status=201
    #Log                            ${resposta.json()}
    Status Should Be               201                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Novo usuário criado com sucesso: ${TOKEN}    #ou a mensagem poderia ser "Token gerado com sucesso!




# 2°- Tipo de testes: Validação/funcionais -> Cenários alternativos (Alternative Paths)
Cadastrar novo usuário sem nome
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            O campo nome completo é obrigatório. ${TOKEN}

Cadastrar novo usuário com nome maior que 100 caracteres
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=Gabriella Fernanda do Santo Souza de Oliveira Costa Lima Pereira Andrade Rocha Martins Carvalho Almeida
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            O campo nome completo é obrigatório. ${TOKEN}

Cadastrar novo usuário com números no nome
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=Paulo Sérgio 37
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            O campo nome completo é obrigatório. ${TOKEN}

Cadastrar novo usuário sem sobrenome
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=Paulo
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Informe o nome e sobrenome com as iniciais em letra maiúscula e sem caracteres especiais. ${TOKEN}

Cadastrar novo usuário sem email
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            O campo e-mail é obrigatório. ${TOKEN}

Cadastrar novo usuário com domínio de email inválido
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=paulo.psov@hotmailcom
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            O e-mail informado é inválido. Informe um e-mail no formato [nome@domínio.com]. ${TOKEN}

Cadastrar novo usuário com espaço no email
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=email com espaco @hotmail.com
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            O e-mail informado é inválido. Informe um e-mail no formato [nome@domínio.com]. ${TOKEN}

Senha obrigatória
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            O campo senha é obrigatório ${TOKEN}

Senha com 7 caracteres
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=123@Tes
    ...                            confirmPassword=123@Tes
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Senha precisa ter: uma letra maiúscula, uma letra minúscula, um número, um caractere especial(@#$%) e tamanho entre 8-12. ${TOKEN}

Senha com 13 caracteres
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=123456@Testes
    ...                            confirmPassword=123456@Testes
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Senha precisa ter: uma letra maiúscula, uma letra minúscula, um número, um caractere especial(@#$%) e tamanho entre 8-12. ${TOKEN}

Nome sem letras maiúsculas
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=paulo sérgio
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Informe o nome e sobrenome com as iniciais em letra maiúscula e sem caracteres especiais. ${TOKEN}

Nome sem letras minúsculas  #BUG BUG BUG BUG BUG BUG BUG BUG BUG BUG BUG BUG BUG
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=PAULO SÉRGIO
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                      ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Informe o nome e sobrenome com as iniciais em letra maiúscula e sem caracteres especiais e as demais letras minúsculas. ${TOKEN}

Senha sem caracteres especiais
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=1234Test
    ...                            confirmPassword=1234Test
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                  ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Senha precisa ter: uma letra maiúscula, uma letra minúscula, um número, um caractere especial(@#$%) e tamanho entre 8-12. ${TOKEN}

Senha sem números
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=abcd@Test
    ...                            confirmPassword=abcd@Test
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                  ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Senha precisa ter: uma letra maiúscula, uma letra minúscula, um número, um caractere especial(@#$%) e tamanho entre 8-12. ${TOKEN}

Falta de confirmação de senha
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=123@Test
    ...                            confirmPassword=
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                  ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            O campo de confirmação de senha é obrigatório. ${TOKEN}

Senhas diferentes
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=123@Test
    ...                            confirmPassword=Test@23
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                  ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            As senhas não conferem. ${TOKEN}

Sem CPF
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=400
    #Log                            ${resposta.json()}
    Status Should Be               400                  ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Deve preencher o CPF com 11 dígitos ${TOKEN}

Email existente
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=bento.fernandes@teste.com
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=409
    #Log                            ${resposta.json()}
    Status Should Be               409                  ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            E-mail já cadastrado. ${TOKEN}

Sem token
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=${CPF_FAKE}
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=403
    #Log                            ${resposta.json()}
    Status Should Be               403                  ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Nenhum token fornecido. ${TOKEN}

CPF existente
    ${token}                       Pegar Token Admin
    Gerar Dados do Usuário Fake
    ${body}                        Create Dictionary
    ...                            fullName=${NOME_FAKE}
    ...                            mail=${EMAIL_FAKE}
    ...                            accessProfile=${accessProfile}
    ...                            cpf=41567802362
    ...                            password=${password}
    ...                            confirmPassword=${password}
    ${headers}                     Create Dictionary    accept=application/json     Content-Type=application/json         Authorization=${token}
    ${resposta}                    POST On Session      alias=chips    url=/user    json=${body}    headers=${headers}    expected_status=409
    #Log                            ${resposta.json()}
    Status Should Be               409                  ${resposta}
    Log                            Resposta de solicitação: ${resposta.content}
    Log                            Nenhum token fornecido. ${TOKEN}