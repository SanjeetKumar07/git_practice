class PostsController < ApplicationController
  include Pundit

before_action :authenticate_user!
before_action :set_post, only: [:edit, :update, :destroy, :show]


  def index
  @posts = Post.includes(:tags, :comments)
               .search(params[:keyword])
               .by_author(params[:author])
               .by_tag(params[:tag])
               .sorted(params[:sort])
               .limit(50)

  @all_authors = Post.where.not(author: [nil, '']).distinct.pluck(:author).sort
  @all_tags = Tag.order(:name)
end

  def new
    @post = Post.new
    @post.tags.build 
  end

  def show
    @post = Post.find(params[:id])
    @comment = Comment.new
  end

  def destroy
    authorize @post
    @post = Post.find(params[:id])
    @post.comments.destroy_all  # Delete all comments manually
    @post.tags.destroy_all
    @post.destroy
    redirect_to posts_path, notice: "Post deleted successfully!"
  end

def create
  @post = Post.new(post_params.except(:tag_list))
  @post.user = current_user
  @post.author = current_user.name
  if @post.save
    tag_names = params[:post][:tag_list].split(',').map(&:strip).reject(&:blank?)
    @post.tags = tag_names.map { |name| Tag.find_or_create_by(name: name) }
    redirect_to posts_path, notice: "Post created successfully!"
  else
    puts @post.errors.full_messages
    render :new, status: :unprocessable_entity
    puts "erorrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr"
  end
end


  def edit
    authorize @post
  end

def update
  authorize @post
  if @post.update(post_params.except(:tag_list))
    # Process comma-separated tags
    tag_names = params[:post][:tag_list].split(',').map(&:strip).reject(&:blank?)
    @post.tags = tag_names.map { |name| Tag.find_or_create_by(name: name) }

    redirect_to posts_path, notice: "Post updated successfully!"
  else
    render :edit, status: :unprocessable_entity
  end
end


private

def set_post
  @post = Post.find(params[:id])
end

  private

 def post_params
  params.require(:post).permit(
    :title, :excerpt, :content, :author, :is_published,
    tags_attributes: [:name] 
  )
end
end
