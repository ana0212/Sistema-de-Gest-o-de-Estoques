from flask import Flask, render_template, redirect, url_for, flash, Blueprint, jsonify, request
from .forms import MovimentacaoForm, AddProductForm  # Certifique-se de que o arquivo forms.py está configurado corretamente
from .models import Produto, Local, Movimentacao, db, StatusStockEnum  # Importando os modelos
from sqlalchemy.exc import IntegrityError
from sqlalchemy import func
from datetime import datetime

bp = Blueprint('main', __name__)

@bp.route('/')
def index():
    return render_template('index.html')

@bp.route('/data_graph', methods=['GET'])
def data_graph():
    # Consultar dados agrupados por tipo e data
    movimentacoes = db.session.query(
        Movimentacao.tipo,
        func.date_trunc('day', Movimentacao.data_movimentacao).label('data'),
        func.sum(Movimentacao.quantidade).label('quantidade')
    ).group_by(Movimentacao.tipo, 'data').order_by('data').all()

    # Estruturar os dados para JSON
    resultado = {}
    for tipo, data, quantidade in movimentacoes:
        data_str = data.strftime('%Y-%m-%d')
        if tipo.name not in resultado:
            resultado[tipo.name] = []
        resultado[tipo.name].append({'data': data_str, 'quantidade': quantidade})
    
    return jsonify(resultado)

@bp.route('/dashboard')
def dashboard():
    # Total de Entradas
    total_entradas = db.session.query(func.sum(Movimentacao.quantidade)).filter(Movimentacao.tipo == 'entrada').scalar() or 0

    # Total de Saídas
    total_saidas = db.session.query(func.sum(Movimentacao.quantidade)).filter(Movimentacao.tipo == 'saida').scalar() or 0

    # Total de Quebras
    total_quebras = db.session.query(func.sum(Movimentacao.quantidade)).filter(Movimentacao.tipo == 'quebra').scalar() or 0

    # Total de Transferências
    total_transferencias = db.session.query(func.sum(Movimentacao.quantidade)).filter(Movimentacao.tipo == 'transferencia').scalar() or 0

    # Produtos mais vendidos
    produtos_mais_vendidos = db.session.query(
        Produto.nome,
        func.sum(Movimentacao.quantidade).label('total_vendas')
    ).join(
        Movimentacao, Produto.produto_id == Movimentacao.produto_id
    ).group_by(
        Produto.produto_id
    ).order_by(
        func.sum(Movimentacao.quantidade).desc()
    ).limit(5).all()

    # Produtos menos vendidos
    produtos_menos_vendidos = db.session.query(
        Produto.nome,
        func.sum(Movimentacao.quantidade).label('total_vendas')
    ).join(
        Movimentacao, Produto.produto_id == Movimentacao.produto_id
    ).group_by(
        Produto.produto_id
    ).order_by(
        func.sum(Movimentacao.quantidade).asc()
    ).limit(5).all()

    # Produtos com status "inativo"
    produtos_inativos = Produto.query.filter(Produto.status_stock == 'Inativo').all()

    # Produtos no estoque máximo
    produtos_maximo = Produto.query.filter(Produto.stock_atual >= Produto.stock_maximo).all()

    # Produtos no estoque mínimo
    produtos_minimo = Produto.query.filter(Produto.stock_atual <= Produto.stock_minimo).all()

    # Verificação de alertas para estoque baixo e produtos inativos
    alertas_estoque_baixo = len(produtos_minimo) > 0
    alertas_produtos_inativos = len(produtos_inativos) > 0

    return render_template('dashboard.html', 
                           total_entradas=total_entradas,
                           total_saidas=total_saidas,
                           total_quebras=total_quebras,
                           total_transferencias=total_transferencias,
                           produtos_mais_vendidos=produtos_mais_vendidos,
                           produtos_menos_vendidos=produtos_menos_vendidos,
                           produtos_inativos=produtos_inativos,
                           produtos_maximo=produtos_maximo,
                           produtos_minimo=produtos_minimo,
                           alertas_estoque_baixo=alertas_estoque_baixo,
                           alertas_produtos_inativos=alertas_produtos_inativos)


@bp.route('/product_catalog', methods=['GET'])
def product_catalog():
    # Pega o número da página da query string, se não existir, usa a página 1
    page = request.args.get('page', 1, type=int)
    
    # Limita o número de produtos por página
    per_page = 5
    
    # Query para pegar os produtos, com paginação
    produtos = Produto.query.order_by(Produto.produto_id.asc()).paginate(page=page, per_page=per_page, error_out=False)
    
    # Retorna o template com os produtos paginados
    return render_template('product_catalog.html', 
                           produtos=produtos.items, 
                           page=produtos.page, 
                           total_pages=produtos.pages)

# Rota para adicionar ou alterar produto
@bp.route('/add_product', methods=['GET', 'POST'])
def add_product():
    form = AddProductForm()

    if form.validate_on_submit():
        produto_nome = form.nome.data.strip()
        produto_existente = Produto.query.filter_by(nome=produto_nome).first()

        if produto_existente:
            # Produto já existe, atualizar os dados
            produto_existente.descricao = form.descricao.data.strip()
            produto_existente.categoria = form.categoria.data.strip()
            produto_existente.stock_maximo = form.stock_maximo.data
            produto_existente.stock_atual = form.stock_atual.data
            produto_existente.stock_encomenda = form.stock_encomenda.data
            produto_existente.stock_minimo = form.stock_minimo.data
            produto_existente.ultimo_preco_compra = form.ultimo_preco_compra.data
            produto_existente.preco_medio_compra = form.preco_medio_compra.data
            produto_existente.iva = form.iva.data
            produto_existente.status_stock = form.status_stock.data
            produto_existente.data_adicao = form.data_adicao.data
            flash("Produto atualizado com sucesso!", "success")
        else:
            # Produto não existe, criar um novo
            novo_produto = Produto(
                nome=produto_nome,
                descricao=form.descricao.data.strip(),
                categoria=form.categoria.data.strip(),
                stock_maximo=form.stock_maximo.data,
                stock_atual=form.stock_atual.data,
                stock_encomenda=form.stock_encomenda.data,
                stock_minimo=form.stock_minimo.data,
                ultimo_preco_compra=form.ultimo_preco_compra.data,
                preco_medio_compra=form.preco_medio_compra.data,
                iva=form.iva.data,
                status_stock=form.status_stock.data,
                data_adicao=form.data_adicao.data
            )
            db.session.add(novo_produto)
            flash("Produto adicionado com sucesso!", "success")

        try:
            db.session.commit()
        except IntegrityError:
            db.session.rollback()
            flash("Erro ao salvar produto. Verifique os dados.", "danger")
        return redirect(url_for('main.add_product'))

    return render_template('add_product.html', form=form)

@bp.route('/catalog_management', methods=['GET'])
def catalog_management():
    # Pega o número da página da query string, se não existir, usa a página 1
    page = request.args.get('page', 1, type=int)
    
    # Limita o número de produtos por página
    per_page = 10
    
    # Query para pegar as movimentacoes, com paginação
    movimentacoes = Movimentacao.query.order_by(Movimentacao.movimentacoes_id.asc()).paginate(page=page, per_page=per_page, error_out=False)
    
    # Retorna o template com as movimentacoes paginadas
    return render_template('catalog_management.html', 
                           movimentacoes=movimentacoes.items, 
                           page=movimentacoes.page, 
                           total_pages=movimentacoes.pages)

# Rota para o gerenciamento de catálogo
@bp.route('/form_catalog_management', methods=['GET', 'POST'])
def form_catalog_management():
    # Obtenha todos os locais da tabela "locais"
    locais = Local.query.all()

    # Obtenha todos os produtos da tabela "produtos"
    produtos = Produto.query.all()

    # Obtenha todas as movimentações do banco de dados
    movimentacoes = Movimentacao.query.all()

    # Instanciar o formulário
    form = MovimentacaoForm()
    form.local_origem.choices = [(local.locais_id, local.nome) for local in locais]
    form.local_destino.choices = [(local.locais_id, local.nome) for local in locais]
    form.produto.choices = [(produto.produto_id, produto.nome) for produto in produtos]

    # Processar o envio do formulário
    if form.validate_on_submit():
        try:
            # Verificar se o produto existe e está ativo
            produto = Produto.query.get(form.produto.data)

            if produto.status_stock == StatusStockEnum.Inativo:
                flash("Produto está inativo! Registre ou altere o produto na página de catálogo de produtos.", "danger")
                return redirect(url_for('main.form_product_catalog'))

            # Verificar se o estoque ficará negativo
            if form.tipo.data in ["saida", "quebra"]:
                if produto.stock_atual - form.quantidade.data < 0:
                    flash("A quantidade solicitada excede o estoque atual do produto.", "danger")
                    return redirect(url_for('main.form_catalog_management'))

            # Criar nova movimentação e salvar no banco de dados
            nova_movimentacao = Movimentacao(
                tipo=form.tipo.data,
                produto_id=form.produto.data,  # Supondo que seja um ID válido de produto
                quantidade=form.quantidade.data,
                data_movimentacao=form.data_movimentacao.data,
                data_registo=form.data_registo.data,
                local_origem_id=form.local_origem.data,  # Usando o ID do local de origem
                local_destino_id=form.local_destino.data if form.local_destino.data else None,  # Usando o ID do local de destino
                observacoes=form.observacoes.data
            )

            # Atualizar o estoque do produto
            if form.tipo.data == "entrada":
                produto.stock_atual += form.quantidade.data
            elif form.tipo.data in ["saida", "quebra"]:
                produto.stock_atual -= form.quantidade.data

            db.session.add(nova_movimentacao)
            db.session.commit()

            flash("Movimentação adicionada com sucesso!", "success")
            return redirect(url_for('main.form_catalog_management'))

        except Exception as e:
            # Registrar o erro para depuração, se necessário
            print(f"Erro ao salvar movimentação: {e}")
            flash("Erro ao salvar movimentação. Verifique os dados.", "danger")

    return render_template('form_catalog_management.html', form=form, locais=locais, movimentacoes=movimentacoes, produtos=produtos)


def create_app():
    """Função de criação do app Flask."""
    app = Flask(__name__)
    app.config['SECRET_KEY'] = 'senha'  # Necessário para flash e Flask-WTF
    app.register_blueprint(bp, url_prefix='/')   # Registrar o blueprint
    return app