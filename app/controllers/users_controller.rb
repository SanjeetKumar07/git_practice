class UsersController < ApplicationController

 def login
    @user = User.new
  end

  def do_login
    user = User.find_by(email: params[:email])
    if user && user.password == params[:password]
      session[:user_id] = user.id
      redirect_to root_path, notice: "Welcome back, #{user.name}!"
    else
      flash.now[:alert] = "Invalid email or password"
      render :login
    end
  end

  def signup
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
        redirect_to login_path
    else
    render :new
    end
  end

  def logout
    session[:user_id] = nil
    redirect_to login_path
  end

  def user_params
    params.require(:user).permit(:name, :email, :password)
  end
end