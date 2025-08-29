*** Settings ***
Resource    ../resource/resourceGeral.resource
Resource    ../resource/loginAdmin.resource
Library     RequestsLibrary
Library     Collections
Library     String
Library     OperatingSystem

# 1°- Tipo de teste: Funcional -> Caminho feliz (happy path)
*** Keywords ***
Cadastrar nova Diretoria
    ${token}               Pegar Token Admin
    Criar Diretoria
    ${body}                Create Dictionary     boardName=${DIRETORIA}
    #Log                    ${body}
    ${headers}             Create Dictionary     accept=application/json       Content-Type=application/json         Authorization=${token}  
    ${resposta}            POST On Session       alias=shogun    url=/board    json=${body}    headers=${headers}    expected_status=201             #alias=chips 
    #Log                    ${resposta.json()}
    ${newBoard}            Get From Dictionary   ${resposta.json()}    newBoard
    ${CODIGO_DIRETORIA}    Get From Dictionary   ${newBoard}           boardCode
    Set Test Variable      ${CODIGO_DIRETORIA}
    Log                    Código gerado: ${CODIGO_DIRETORIA}
    Set Test Variable      ${DIRETORIA_ID}       ${resposta.json()["newBoard"]["_id"]}
    Log                    ${DIRETORIA_ID}


Cadastrar nova Diretoria com letras Maiús/Minús/Acentua/&
    ${token}               Pegar Token Admin
    Criar Diretoria
    ${body}                Create Dictionary     boardName=Acentuações & ${DIRETORIA}
    #Log                    ${body}
    ${headers}             Create Dictionary     accept=application/json       Content-Type=application/json         Authorization=${token}  
    ${resposta}            POST On Session       alias=shogun    url=/board    json=${body}    headers=${headers}    expected_status=201             #alias=chips 
    #Log                    ${resposta.json()}
    ${newBoard}            Get From Dictionary   ${resposta.json()}    newBoard
    ${CODIGO_DIRETORIA}    Get From Dictionary   ${newBoard}           boardCode
    Set Test Variable      ${CODIGO_DIRETORIA}
    Log                    Código gerado: ${CODIGO_DIRETORIA}
    Set Test Variable      ${DIRETORIA_ID}       ${resposta.json()["newBoard"]["_id"]}
    Log                    ${DIRETORIA_ID}



# 2°- Tipo de testes: Validação/funcionais -> Cenários alternativos (Alternative Paths)
Criar Diretoria com 1 caracter no nome  #BUG retorno 201 ao invés de 400
    ${token}               Pegar Token Admin
    ${body}                Create Dictionary    boardName=B
    #Log                    ${body}
    ${headers}             Create Dictionary    accept=application/json      Content-Type=application/json         Authorization=${token}  
    ${resposta}            POST On Session      alias=shogun   url=/board    json=${body}    headers=${headers}    expected_status=400                 #alias=chips 
    Log                    ${resposta.json()}

Criar Diretoria com 2 caracteres no nome    #BUG retorno 201 ao invés de 400
    ${token}               Pegar Token Admin
    Criar Diretoria com 2 caracteres
    ${body}                Create Dictionary    boardName=${DIRETORIA2}
    #Log                    ${body}
    ${headers}             Create Dictionary    accept=application/json      Content-Type=application/json         Authorization=${token}  
    ${resposta}            POST On Session      alias=shogun   url=/board    json=${body}    headers=${headers}    expected_status=201                 #alias=chips 
    Log                    ${resposta.json()}

Criar Diretoria com 50 caracteres no nome  
    ${token}               Pegar Token Admin
    Criar Diretoria com 50 caracteres
    ${body}                Create Dictionary     boardName=${DIRETORIA50}
    #Log                    ${body}
    ${headers}             Create Dictionary     accept=application/json      Content-Type=application/json         Authorization=${token}  
    ${resposta}            POST On Session       alias=shogun    url=/board    json=${body}    headers=${headers}    expected_status=201                 #alias=chips 
    log                    ${resposta.json()}

Criar Diretoria com 51 caracteres no nome  
    ${token}               Pegar Token Admin
    Criar Diretoria com 51 caracteres
    ${body}                Create Dictionary     boardName=${DIRETORIA51}
    #Log                    ${body}
    ${headers}             Create Dictionary     accept=application/json      Content-Type=application/json         Authorization=${token}  
    ${resposta}            POST On Session       alias=shogun    url=/board    json=${body}    headers=${headers}    expected_status=400                 #alias=chips 
    log                    ${resposta.json()}

Criar Diretoria Caixa Alta e Sem Acentos
    ${token}                         Pegar Token Admin
    Criar Diretoria
    ${nome_diretoria}                Set Variable          Direção de Projetos & ${DIRETORIA}    # Remove acentos e deixa maiúsculo no nome da diretoria
    ${nome_diretoria_sem_acentos}    Removedor de acentuações/caixa alta    ${nome_diretoria}    # Remove acentos e deixa maiúsculo no nome da diretoria
    ${body}                          Create Dictionary     boardName=${nome_diretoria_sem_acentos}
    #Log                              ${body}
    ${headers}                       Create Dictionary     accept=application/json      Content-Type=application/json         Authorization=${token}  
    ${resposta}                      POST On Session       alias=shogun   url=/board    json=${body}    headers=${headers}    expected_status=201                 #alias=chips 
    Log                              ${resposta.json()}

Não permitir duplicidade de nome
    ${token}               Pegar Token Admin
    ${body}                Create Dictionary     boardName=Recursos Recursos
    #Log                    ${body}
    ${headers}             Create Dictionary     accept=application/json      Content-Type=application/json         Authorization=${token}
    ${resposta}            POST On Session       alias=shogun    url=/board    json=${body}    headers=${headers}    expected_status=409                 #alias=chips 
    Log                    ${resposta.json()}

Diretoria em caixa alta no back-end
    ${token}                  Pegar Token Admin
    Criar Diretoria    
    ${retorno_caixaalta}      Convert To Upper Case    Operações Logistícas ${DIRETORIA}
    Set Test Variable         ${retorno_noback}        ${retorno_caixaalta}
    #Log                       ${retorno_noback}
    ${body}                   Create Dictionary        boardName=${retorno_noback}
    #Log                       ${body}
    ${headers}                Create Dictionary        accept=application/json       Content-Type=application/json         Authorization=${token}
    ${resposta}               POST On Session          alias=shogun    url=/board    json=${body}    headers=${headers}    expected_status=201                 #alias=chips 
    Log                       ${resposta.json()}

Cadastrar nova Diretoria sem nome
    ${token}               Pegar Token Admin
    ${body}                Create Dictionary     boardName=
    #Log                    ${body}
    ${headers}             Create Dictionary     accept=application/json       Content-Type=application/json         Authorization=${token}  
    ${resposta}            POST On Session       alias=shogun    url=/board    json=${body}    headers=${headers}    expected_status=400             #alias=chips 
    #Log                    ${resposta.json()}
    Should Be Equal As Strings         ${resposta.json()['error'][0]}    O campo 'diretoria' é obrigatório.

Conferir campos na Listagem de Diretorias
    ${token}              Pegar Token Admin
    ${headers}            Create Dictionary    accept=application/json       Content-Type=application/json    Authorization=${token}
    ${resposta}           GET On Session       alias=shogun    url=/board    headers=${headers}               expected_status=200
    ${diretorias}         Set Variable         ${resposta.json()}
    ${campos_esperados}   Create List          boardName    boardCode     status     # Lista dos campos obrigatórios que esperamos no JSON

    FOR    ${diretoria}    IN    @{diretorias}
        ${chaves}         Evaluate      list(${diretoria}.keys())
        List Should Contain Sub List    ${chaves}    ${campos_esperados}
    END

Validar Ordenação por ordem de Cadastro
    ${token}              Pegar Token Admin
    ${headers}            Create Dictionary    accept=application/json    Content-Type=application/json    Authorization=${token}
    ${resposta}           GET On Session       alias=shogun    url=/board    headers=${headers}    expected_status=200
    ${lista}              Set Variable         ${resposta.json()}

    ${ids}                Create List    # Extrair o campo de ordenação — pode ser 'createdAt' ou 'id'
    FOR    ${item}    IN    @{lista}
        Append To List    ${ids}    ${item["_id"]}
    END
    ${ids_ordenados}      Evaluate    sorted(${ids})    # Verificar se está ordenado em ordem crescente
    Should Be Equal       ${ids}    ${ids_ordenados}


Criar e Inativar Diretoria
    ${token}           Pegar Token Admin
    Criar diretoria
    ${body_create}     Create Dictionary    boardName=Teste diretoria inativa ${DIRETORIA}   status=True

    ${headers}         Create Dictionary    accept=application/json    Content-Type=application/json    Authorization=${token}
    ${res_create}      POST On Session    alias=shogun    url=/board    json=${body_create}    headers=${headers}    expected_status=201
    ${id}              Set Variable    ${res_create.json()["newBoard"]["_id"]}

    ${body_update}     Create Dictionary    boardName=Teste diretoria inativa ${DIRETORIA}   status=${False}     # Inativar diretoria criada
    ${resposta_put}    PUT On Session     alias=shogun    url=/board/${id}    json=${body_update}    headers=${headers}    expected_status=200             #alias=chips 

    ${res_por_id}      GET On Session    alias=shogun    url=/board/${id}    headers=${headers}    expected_status=200    # Consultar novamente pelo ID
    #Log                ${res_por_id.json()}
    ${status_inativa}  Set Variable    ${res_por_id.json()["board"]["status"]}
    
    Should Be Equal As Strings    ${status_inativa}  False    Diretoria não está inativa    # Validar se realmente ficou inativa

Exibir mensagem de sucesso ao editar
    ${token}           Pegar Token Admin
    Criar Diretoria

    ${bodyEdicao}      Create Dictionary    boardName=Editar nome diretoriaaaaaa ${DIRETORIA}
    ${headers}         Create Dictionary    accept=application/json       Content-Type=application/json    Authorization=${token}
    ${resposta}        POST On Session      alias=shogun    url=/board    json=${bodyEdicao}    headers=${headers}    expected_status=201
    ${id_Edicao}       Set Variable         ${resposta.json()["newBoard"]["_id"]}

    ${bodyUpdate}      Create Dictionary    boardName=Testado Editado ${DIRETORIA}
    ${repostaPut}      PUT On Session       alias=shogun    url=/board/${id_Edicao}    json=${bodyUpdate}    headers=${headers}    expected_status=200
    Set Variable       ${resposta.json()}
    Should Be Equal As Strings              ${resposta.json()["msg"]}  Cadastro realizado com sucesso!

Números no nome
    ${token}          Pegar Token Admin
    ${bodyNumeros}    Create Dictionary     boardName=123456789
    ${headers}        Create Dictionary     accept=application/json       Content-Type=application/json    Authorization=${token}
    ${resposta}       POST On Session       alias=shogun    url=/board    json=${bodyNumeros}    headers=${headers}    expected_status=400
    Set Variable      ${resposta.json()}
    Should Be Equal As Strings              ${resposta.json()['error'][0]}    O campo 'diretoria' só pode conter letras e o caractere especial '&'.


#Deletar diretoria
#    ${token}             Pegar Token Admin
#    Criar Diretoria
#    ${body}              Create Dictionary    boardName=Deletar Diretoria & ${DIRETORIA}
#    ${headers}           Create Dictionary    accept=application/json       Content-Type=application/json         Authorization=${token}
#    ${resposta}          POST On Session      alias=shogun    url=/board    json=${body}    headers=${headers}    expected_status=201
#    ${id}                Set Variable         ${resposta.json()["newBoard"]["_id"]}

#    ${bodyDelete}        Create Dictionary          boardName=Deletar Diretoria & ${DIRETORIA}
#    ${respostaDelete}    DELETE On Session    alias=shogun    url=/board/${id}    json=${bodyDelete}    headers=${headers}    expected_status=200
#    Set Variable         ${resposta.json()}

    