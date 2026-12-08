import pandas as pd


# Mostra as informações básicas de uma tabela, para conferir se foi lida direito
def conferir(nome, tabela):
    print()
    print("=" * 60)
    print(nome)
    print("=" * 60)

    print("\n--- Linhas e colunas ---")
    print(tabela.shape)

    print("\n--- Colunas e tipos ---")
    tabela.info()

    print("\n--- Primeiras linhas ---")
    print(tabela.head())

    print("\n--- Valores vazios por coluna ---")
    print(tabela.isnull().sum())


# Leitura dos CSVs exportados do FreeSQL
q1 = pd.read_csv("data/query_01.csv")
q2 = pd.read_csv("data/query_02.csv")

conferir("Query 1: departamento e cargo", q1)
conferir("Query 2: região e localização", q2)
