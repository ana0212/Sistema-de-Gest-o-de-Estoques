from flask_wtf import FlaskForm
from wtforms import (
    StringField,
    SelectField,
    IntegerField,
    FloatField,
    DateField,
    TextAreaField,
    SubmitField
)
from wtforms.validators import DataRequired, Length, Optional, NumberRange
from .models import StatusStockEnum

# Formulário para adicionar produtos
class AddProductForm(FlaskForm):
    nome = StringField("Nome do Produto", validators=[DataRequired(), Length(min=3, max=100)])
    descricao = TextAreaField("Descrição", validators=[Optional(), Length(max=500)])
    categoria = StringField("Categoria", validators=[Optional(), Length(max=100)])
    stock_maximo = IntegerField("Stock Máximo", validators=[DataRequired(), NumberRange(min=0)])
    stock_atual = IntegerField("Stock Atual", validators=[DataRequired(), NumberRange(min=0)])
    stock_encomenda = IntegerField("Stock para Encomenda", validators=[Optional(), NumberRange(min=0)])
    stock_minimo = IntegerField("Stock Mínimo", validators=[Optional(), NumberRange(min=0)])
    ultimo_preco_compra = FloatField("Último Preço de Compra", validators=[Optional(), NumberRange(min=0)])
    preco_medio_compra = FloatField("Preço Médio de Compra", validators=[Optional(), NumberRange(min=0)])
    iva = FloatField("IVA (%)", validators=[Optional(), NumberRange(min=0, max=100)])
    status_stock = SelectField(
        'Status no Stock',
        choices=[(status.value, status.name) for status in StatusStockEnum],
        validators=[DataRequired()]
    )
    data_adicao = DateField("Data de Adição", format='%Y-%m-%d', validators=[Optional()])
    submit = SubmitField("Adicionar/Alterar Produto")

# Formulário para registrar movimentações
class MovimentacaoForm(FlaskForm):
    tipo = SelectField(
        "Tipo de Movimentação",
        choices=[
            ("entrada", "Entrada"),
            ("saida", "Saída"),
            ("quebra", "Quebra"),
            ("transferencia", "Transferência")
        ],
        validators=[DataRequired()]
    )
    produto = SelectField("Produto", coerce=int, validators=[DataRequired()])
    quantidade = IntegerField("Quantidade", validators=[DataRequired(), NumberRange(min=1)])
    data_movimentacao = DateField("Data da Movimentação", validators=[DataRequired()], format='%Y-%m-%d')
    data_registo = DateField("Data do Registo", validators=[DataRequired()], format='%Y-%m-%d')
    local_origem = SelectField("Local de Origem", coerce=int, validators=[DataRequired()])
    local_destino = SelectField("Local de Destino", coerce=int, validators=[Optional()]  # Validado dinamicamente no front-end
    )
    observacoes = TextAreaField("Observações", validators=[Optional(), Length(max=500)])
    submit = SubmitField("Registar")