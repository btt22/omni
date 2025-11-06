class LessonsController < ApplicationController
    

    def find_course
        @course = Course.find(params[:course_id])
    end

    def index
        @lessons = Lesson.where(course_id: @course.id)
    end
    
    def new
        unless current_user && current_user.educator?   
            redirect_to course_path(@course), notice: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden
            #redirect_to root_path
        end
        @course = Course.find(params[:course_id])
        @lesson = Lesson.new
    end
    
    def create
        unless current_user && current_user.educator?
            redirect_to course_path(@course), notice: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden
            #redirect_to root_path
        end
        @course = Course.find(params[:course_id])
        @lesson = @course.lesson.build(lesson_params)
        if @lesson.save
            redirect_to course_path(@course)
        else
            render :new, shows: :unprocessable_entity
        end
    end

    def edit
        unless current_user && current_user.educator?
            redirect_to course_path(@course), notice: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden
            #redirect_to root_path
        end
        @lesson = Lesson.find(params[:id])
        @course = Course.find(params[:course_id])
    end
    
    def update
        unless current_user && current_user.educator?
            redirect_to root_path
        end
        @course = Course.find(params[:course_id])
        @lesson = Lesson.find(params[:id])
        if @lesson.update(lesson_params)
          redirect_to course_path(@course), notice: "Lezione aggiornata con successo."
        else
          render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        unless current_user && current_user.educator?
            redirect_to root_path, notice: 'Accesso negato. Devi essere un amministratore per accedere a questa pagina.', status: :forbidden            
        end
        @course = Course.find(params[:course_id])
        @lessons = Lesson.where(course_id: @course.id)
        @lesson = @lessons.find(params[:id])
        @lesson.destroy   
        redirect_to courses_path, status: :see_other
    end

    private
        def lesson_params
          params.require(:lesson).permit(:title, :content, :read)
        end
end
