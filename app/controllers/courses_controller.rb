class CoursesController < ApplicationController

    def index
        @courses = Course.all.map do |course|
            average = course.reviews.average(:rating)&.round(1)
            course.define_singleton_method(:average_rating) { average }
            course
        end
    end

    def show
        @course = Course.find(params[:id])
        @lessons = Lesson.where(course_id: @course.id)
        @review = @course.reviews.new
    end

    def new
        unless current_user && current_user.educator?
            render plain: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden
            #redirect_to root_path
        end
        @course = Course.new
    end

    def create
        unless current_user && current_user.educator? 
            redirect_to root_path, notice: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden
        end
        @course = Course.new(course_params)
        if @course.save
            redirect_to courses_path
        else
            render :new, shows: :unprocessable_entity
        end
    end

    def edit
        unless current_user && current_user.educator? 
            redirect_to root_path, notice: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden            
        end
        @course = Course.find(params[:id])
    end
    
    def update
        unless current_user && current_user.educator? 
            redirect_to root_path, notice: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden            
        end
        @course = Course.find(params[:id])
        if @course.update(course_params)
            @course.save
            redirect_to courses_path
        else
            render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        unless current_user && current_user.educator? 
            redirect_to root_path, notice: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden            
        end
        @course = Course.find(params[:id])
        @course.destroy   
        redirect_to courses_path, status: :see_other
    end
    
    private
        def course_params
            params.require(:course).permit(:name, :description)
        end

end
