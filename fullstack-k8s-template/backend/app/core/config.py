from functools import lru_cache

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_name: str = "Fullstack K8s FastAPI"
    app_env: str = "local"
    api_prefix: str = "/api"

    # React frontend 주소입니다.
    # 여러 origin은 콤마로 구분합니다.
    cors_origins: str = "http://frontend.lab,http://localhost:5173,http://localhost:8088"

    # PostgreSQL 연결 설정입니다.
    postgres_host: str = "localhost"
    postgres_port: int = 5432
    postgres_db: str = "appdb"
    postgres_user: str = "appuser"
    postgres_password: str = "app-password-change-me"

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )

    @property
    def database_url(self) -> str:
        return (
            "postgresql+psycopg://"
            f"{self.postgres_user}:{self.postgres_password}"
            f"@{self.postgres_host}:{self.postgres_port}"
            f"/{self.postgres_db}"
        )


@lru_cache
def get_settings() -> Settings:
    return Settings()
