class Admin::UsersController < Admin::BaseController
  before_action :set_user, only: [:edit, :update, :destroy, :toggle_admin]

  def index
    @users = User.order(created_at: :desc)
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to admin_users_path, notice: "Utilisateur mis à jour"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @user == current_user
      redirect_to admin_users_path, alert: "Vous ne pouvez pas supprimer votre propre compte"
      return
    end
    @user.destroy
    redirect_to admin_users_path, notice: "Utilisateur supprimé"
  end

  def toggle_admin
    if @user == current_user
      redirect_to admin_users_path, alert: "Vous ne pouvez pas changer votre statut admin"
      return
    end
    @user.update(admin: !@user.admin?)
    redirect_to admin_users_path, notice: "Statut admin mis à jour"
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:email, :username)
  end
end