from . import db
from sqlalchemy import Enum
import enum

class StatusStockEnum(enum.Enum):
    Ativo = "Ativo"
    Inativo = "Inativo"

class TipoMovimentacaoEnum(enum.Enum):
    entrada = "Entrada"
    saida = "Saída"
    quebra = "Quebra"
    transferencia = "Transferência"

class Produto(db.Model):
    __tablename__ = 'produtos'
    produto_id = db.Column(db.Integer, primary_key=True)  # Altere para produto_id
    nome = db.Column(db.String(100), nullable=False)
    descricao = db.Column(db.String(255), nullable=True)
    categoria = db.Column(db.String(100), nullable=True)
    stock_maximo = db.Column(db.Integer, nullable=True)
    stock_atual = db.Column(db.Integer, nullable=True)
    stock_encomenda = db.Column(db.Integer, nullable=True)
    stock_minimo = db.Column(db.Integer, nullable=True)
    ultimo_preco_compra = db.Column(db.Float, nullable=True)
    preco_medio_compra = db.Column(db.Float, nullable=True)
    iva = db.Column(db.Float, nullable=True)
    status_stock = db.Column(Enum(StatusStockEnum), nullable=False)  # Usando ENUM para o status
    data_adicao = db.Column(db.DateTime, nullable=False)

class Local(db.Model):
    __tablename__ = 'locais'
    locais_id = db.Column(db.Integer, primary_key=True)  # Altere para locais_id
    nome = db.Column(db.String(100), nullable=False, unique=True)
    descricao = db.Column(db.String(255), nullable=True)

class Movimentacao(db.Model):
    __tablename__ = 'movimentacoes'
    movimentacoes_id = db.Column(db.Integer, primary_key=True)
    tipo = db.Column(Enum(TipoMovimentacaoEnum, name="TipoMovimentacaoEnum"), nullable=False)  # Enum para tipos de movimentação
    produto_id = db.Column(db.Integer, db.ForeignKey('produtos.produto_id'), nullable=False)
    local_origem_id = db.Column(db.Integer, db.ForeignKey('locais.locais_id'), nullable=True)
    local_destino_id = db.Column(db.Integer, db.ForeignKey('locais.locais_id'), nullable=True)  # Pode ser NULL
    quantidade = db.Column(db.Integer, nullable=False)
    observacoes = db.Column(db.String(255), nullable=True)
    data_movimentacao = db.Column(db.DateTime, nullable=False)
    data_registo = db.Column(db.DateTime, nullable=False)

    produto = db.relationship('Produto', backref='movimentacoes')
    local_origem = db.relationship('Local', foreign_keys=[local_origem_id], backref='movimentacoes_origem')
    local_destino = db.relationship('Local', foreign_keys=[local_destino_id], backref='movimentacoes_destino')
