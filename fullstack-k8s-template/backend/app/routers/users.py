from fastapi import APIRouter, Depends
from sqlalchemy import select
from sqlalchemy.orm import Session

from app.db.session import get_db
from app.models.user import AppUser
from app.schemas.user import UserRead

router = APIRouter(
    prefix="/api/users",
    tags=["users"],
)


@router.get("", response_model=list[UserRead])
def list_users(db: Session = Depends(get_db)):
    statement = select(AppUser).order_by(AppUser.id)
    result = db.execute(statement)

    return result.scalars().all()
