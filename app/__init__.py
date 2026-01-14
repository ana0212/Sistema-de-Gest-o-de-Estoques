from flask import Flask
from flask_sqlalchemy import SQLAlchemy

db = SQLAlchemy()

def create_app(config_name="default"):
    app = Flask(__name__)

    # Configuração manual do SQLAlchemy URI
    app.config['SQLALCHEMY_DATABASE_URI'] = "postgresql://postgres:senha@localhost:5432/beleza"
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False  # Desativar notificações desnecessárias

    # Configuração do app
    from .config import config
    app.config.from_object(config[config_name])

    # Inicialização do banco de dados
    db.init_app(app)

    # Importação de blueprints e modelos
    from .models import Produto, Movimentacao, Local
    from .routes import bp
    app.register_blueprint(bp, url_prefix='/')

    # Criação do banco (apenas para desenvolvimento!)
    with app.app_context():
        db.create_all()

    return app
