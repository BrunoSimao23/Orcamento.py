import csv

def gerar_orcamento_rm():
    print("--- Sistema de Orçamento Imobiliária R.M ---")
    
    # 1. Coleta de dados
    tipo = input("Tipo de imóvel (A-Apartamento, C-Casa, E-Estudio): ").upper()
    quartos = int(input("Quantidade de quartos (1 ou 2): "))
    vagas = int(input("Quantidade de vagas de garagem: "))
    tem_criancas = input("Possui crianças? (S/N): ").upper() == 'S'
    parcelas_contrato = int(input("Parcelar contrato (R$ 2000) em quantas vezes? (1 a 5): "))

    # 2. Definição de Valores Base
    aluguel_base = 0
    taxa_contrato_total = 2000.00
    
    if tipo == 'A':
        aluguel_base = 700.00
        if quartos == 2: aluguel_base += 200.00
        if vagas > 0: aluguel_base += 300.00
        if not tem_criancas: aluguel_base *= 0.95 # Desconto de 5%
        
    elif tipo == 'C':
        aluguel_base = 900.00
        if quartos == 2: aluguel_base += 250.00
        if vagas > 0: aluguel_base += 300.00
        
    elif tipo == 'E':
        aluguel_base = 1200.00
        if vagas >= 2:
            aluguel_base += 250.00 + (max(0, vagas - 2) * 60.00)
        elif vagas == 1:
            aluguel_base += 250.00 # Assume-se o valor base do pacote de 2 vagas

    # 3. Cálculo das Parcelas
    valor_parcela_contrato = taxa_contrato_total / parcelas_contrato
    
    # 4. Exibição e Geração de CSV
    print(f"\nValor Aluguel Mensal: R$ {aluguel_base:.2f}")
    
    with open('orcamento_rm.csv', mode='w', newline='', encoding='utf-8') as file:
        writer = csv.writer(file)
        writer.writerow(['Mes', 'Aluguel', 'Parcela Contrato', 'Total Mensal'])
        
        for mes in range(1, 13):
            p_contrato = valor_parcela_contrato if mes <= parcelas_contrato else 0.0
            total = aluguel_base + p_contrato
            writer.writerow([mes, f"{aluguel_base:.2f}", f"{p_contrato:.2f}", f"{total:.2f}"])
            print(f"Mês {mes}: Total R$ {total:.2f}")

    print("\nArquivo 'orcamento_rm.csv' gerado com sucesso!")

# Executar o desafio
gerar_orcamento_rm()
