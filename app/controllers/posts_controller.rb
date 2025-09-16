class PostsController < ApplicationController
  def index
    @posts = Post.all.order(created_at: :desc)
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
    @post = Post.find(params[:id])
    @post.destroy
    redirect_to posts_path, notice: "Post deleted successfully!"
  end

def create
  @post = Post.new(post_params.except(:tag_list))
  if @post.save
    tag_names = params[:post][:tag_list].split(',').map(&:strip).reject(&:blank?)
    @post.tags = tag_names.map { |name| Tag.find_or_create_by(name: name) }
    redirect_to posts_path, notice: "Post created successfully!"
  else
    render :new, status: :unprocessable_entity
  end
end


  def edit
    @post = Post.find(params[:id])
  end

def update
  @post = Post.find(params[:id])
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

 def post_params
  params.require(:post).permit(
    :title, :excerpt, :content, :author, :is_published,
    tags_attributes: [:name] 
  )
end
end
